# Local build and test. Variables: PHP_VERSION, NODE_VERSION, TARGET (base|browser), IMAGE.
PHP_VERSION ?= 8.4
NODE_VERSION ?= 24
TARGET ?= base
IMAGE ?= laravel-ci
TAG := $(IMAGE):$(PHP_VERSION)$(if $(filter browser,$(TARGET)),-browser,)
NETWORK := laravel-ci-test

.PHONY: build smoke integration test lint clean

build:
	docker buildx build --load --target $(TARGET) \
		--build-arg PHP_VERSION=$(PHP_VERSION) --build-arg NODE_VERSION=$(NODE_VERSION) \
		-t $(TAG) .

smoke:
	docker run --rm -v "$(CURDIR)/tests:/tests:ro" $(TAG) bash /tests/smoke.sh $(TARGET) $(PHP_VERSION)

integration:
	docker network create $(NETWORK) >/dev/null 2>&1 || true
	docker run -d --rm --name $(NETWORK)-mysql --network $(NETWORK) -e MYSQL_ROOT_PASSWORD=password mysql:8.4 >/dev/null
	docker run -d --rm --name $(NETWORK)-pgsql --network $(NETWORK) -e POSTGRES_PASSWORD=password postgres:17 >/dev/null
	until docker exec $(NETWORK)-mysql mysqladmin ping -h 127.0.0.1 -ppassword --silent >/dev/null 2>&1; do sleep 2; done
	until docker exec $(NETWORK)-pgsql pg_isready -U postgres >/dev/null 2>&1; do sleep 2; done
	docker run --rm --network $(NETWORK) -e DB_HOST_MYSQL=$(NETWORK)-mysql -e DB_HOST_PGSQL=$(NETWORK)-pgsql \
		-v "$(CURDIR)/tests:/tests:ro" $(TAG) bash /tests/integration.sh; \
		status=$$?; docker rm -f $(NETWORK)-mysql $(NETWORK)-pgsql >/dev/null; exit $$status

test: build smoke integration

lint:
	docker run --rm -i -v "$(CURDIR)/.hadolint.yaml:/.config/hadolint.yaml:ro" hadolint/hadolint:latest < Dockerfile
	docker buildx build --check --target base .
	docker buildx build --check --target browser .
	docker run --rm -v "$(CURDIR):/mnt" -w /mnt koalaman/shellcheck:stable tests/*.sh
	docker run --rm -v "$(CURDIR):/repo" -w /repo rhysd/actionlint:1.7.7 -color

clean:
	docker image rm -f $(TAG) 2>/dev/null || true
