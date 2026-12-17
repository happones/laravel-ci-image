<div align="center">

# laravel-ci

**A fast, tested and signed Docker image to run Laravel and PHP pipelines on any CI/CD.**

PHP 8.3 · 8.4 · 8.5 — Composer — Node.js 24 (npm, pnpm, yarn) — MySQL, PostgreSQL and SQLite clients — Chromium for Dusk and Playwright

**English** · [Español](README.es.md) · [简体中文](README.zh-CN.md) · [Português (Brasil)](README.pt-BR.md) · [Deutsch](README.de.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[![Build](https://github.com/happones/laravel-ci-image/actions/workflows/build.yml/badge.svg)](https://github.com/happones/laravel-ci-image/actions/workflows/build.yml)
[![Release](https://img.shields.io/github/v/release/happones/laravel-ci-image?sort=semver)](https://github.com/happones/laravel-ci-image/releases)
[![Docker Pulls](https://img.shields.io/docker/pulls/happones/laravel-ci-image?logo=docker&logoColor=white)](https://hub.docker.com/r/happones/laravel-ci-image)
[![Image size](https://img.shields.io/docker/image-size/happones/laravel-ci-image/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/happones/laravel-ci-image/tags)
<br>
[![PHP](https://img.shields.io/badge/PHP-8.3%20%7C%208.4%20%7C%208.5-777BB4?logo=php&logoColor=white)](#tags)
[![Node.js](https://img.shields.io/badge/Node.js-24%20LTS-5FA04E?logo=nodedotjs&logoColor=white)](#whats-inside)
[![Platforms](https://img.shields.io/badge/platforms-amd64%20%7C%20arm64-2496ED?logo=docker&logoColor=white)](#tags)
[![Signed with Sigstore](https://img.shields.io/badge/signed-Sigstore-7B3FE4?logo=sigstore&logoColor=white)](#verify-the-image)
[![License: MIT](https://img.shields.io/github/license/happones/laravel-ci-image)](LICENSE)
[![Contributor Covenant](https://img.shields.io/badge/Contributor%20Covenant-2.1-4baaaa.svg)](CODE_OF_CONDUCT.md)

</div>

---

## Contents

- [Why](#why)
- [Quick start](#quick-start)
- [Tags](#tags)
- [What's inside](#whats-inside)
- [Use it on your CI/CD](#use-it-on-your-cicd)
  - [GitHub Actions](#github-actions) · [GitLab CI/CD](#gitlab-cicd) · [Bitbucket Pipelines](#bitbucket-pipelines) · [CircleCI](#circleci) · [Azure Pipelines](#azure-pipelines) · [Jenkins](#jenkins) · [Woodpecker / Drone](#woodpecker--drone)
- [Recipes](#recipes)
  - [Parallel tests](#parallel-tests) · [Schema dump](#schema-dump) · [Code coverage](#code-coverage) · [Browser tests](#browser-tests) · [Caching](#caching) · [Deploying over SSH](#deploying-over-ssh)
- [Runtime configuration (environment variables)](#runtime-configuration-environment-variables)
- [Build your own variant (build arguments)](#build-your-own-variant-build-arguments)
- [Verify the image](#verify-the-image)
- [How it is built and released](#how-it-is-built-and-released)
- [Contributing](#contributing) · [Security](#security) · [License](#license)

## Why

Most Laravel pipelines start by installing PHP extensions, Node.js and database
clients on every run. Compiling `gd`, `intl` or `redis` alone takes minutes on
a shared runner, and it happens again in every job.

`laravel-ci` ships all of that ready to use:

- **Fast** — nothing to install in your jobs: extensions, Composer, Node.js and
  clients are already there.
- **Complete** — everything a Laravel app needs to lint, type-check, test (on
  SQLite, MySQL or PostgreSQL), build its assets, run browser tests and deploy.
- **Tested** — every image is checked against a fresh Laravel application on
  SQLite, MySQL 8.4 and PostgreSQL 17 before it is published.
- **Current** — rebuilt every week on the latest official `php` and `node`
  images and Debian security patches.
- **Trustworthy** — multi-arch (amd64 and arm64, built natively), signed with
  Sigstore, with an SBOM and build provenance attached.
- **Portable** — a plain Docker image: GitHub Actions, GitLab, Bitbucket,
  CircleCI, Azure, Jenkins, Woodpecker, Drone or your laptop.

## Quick start

```bash
docker run --rm -it -v "$PWD:/app" -w /app happones/laravel-ci-image:8.4 bash
```

```bash
composer install && php artisan test
npm ci && npm run build
```

## Tags

Images are published to Docker Hub as
[`happones/laravel-ci-image`](https://hub.docker.com/r/happones/laravel-ci-image), for
`linux/amd64` and `linux/arm64`.

| Tag | PHP | Variant | Kind |
| --- | --- | --- | --- |
| `8.5`, `latest` | 8.5 | base | rolling |
| `8.4` | 8.4 | base | rolling |
| `8.3` | 8.3 | base | rolling |
| `8.5-browser`, `browser` | 8.5 | browser | rolling |
| `8.4-browser` | 8.4 | browser | rolling |
| `8.3-browser` | 8.3 | browser | rolling |
| `8.4-1.0.0`, `8.4-1.0` | 8.4 | base | release |
| `8.4-browser-1.0.0`, `8.4-browser-1.0` | 8.4 | browser | release |

- **Rolling tags** (`8.4`, `8.4-browser`, `latest`) move to every new release and
  to the weekly rebuild, so they always carry the latest PHP patch release and
  security fixes. Use them when you want to stay current.
- **Release tags** (`8.4-1.0.0`) never move. Use them, or pin the digest
  (`happones/laravel-ci-image:8.4@sha256:…`), when you need reproducible builds.
- **Variants**: `base` covers almost every pipeline; `browser` adds Chromium for
  Laravel Dusk, Pest browser tests and Playwright (about 0.8 GB more, uncompressed).

## What's inside

| | `base` | `browser` |
| --- | :---: | :---: |
| Debian 13 (trixie) | ✅ | ✅ |
| PHP 8.3 / 8.4 / 8.5 (official `php:*-cli` image) | ✅ | ✅ |
| Composer 2 | ✅ | ✅ |
| Node.js 24 LTS, npm, npx | ✅ | ✅ |
| Corepack with `pnpm` and `yarn` shims | ✅ | ✅ |
| MySQL/MariaDB client (`mysql`, `mysqldump`) | ✅ | ✅ |
| PostgreSQL 17 client (`psql`, `pg_dump`) | ✅ | ✅ |
| SQLite 3 | ✅ | ✅ |
| git, curl, jq, rsync, openssh-client, zip, unzip, xz, gnupg, librsvg2-bin (`rsvg-convert`) | ✅ | ✅ |
| Chromium and ChromeDriver (same version) | | ✅ |
| Playwright system libraries, fonts (Liberation, Noto emoji), Xvfb | | ✅ |

**PHP extensions**: `bcmath`, `ctype`, `curl`, `dom`, `exif`, `fileinfo`,
`filter`, `gd`, `gmp`, `iconv`, `intl`, `mbstring`, `opcache`, `openssl`,
`pcntl`, `pcov`, `pdo_mysql`, `pdo_pgsql`, `pdo_sqlite`, `pgsql`, `redis`,
`session`, `sockets`, `sodium`, `sqlite3`, `tokenizer`, `xml`, `zip`, `zlib`.
Need another one? Pass `EXTRA_PHP_EXTENSIONS` (see [build arguments](#build-your-own-variant-build-arguments)).

**PHP settings** tuned for CI: no memory or time limit, OPcache in the CLI,
UTC, errors to stderr. Each one can be changed per job with an
[environment variable](#runtime-configuration-environment-variables).

## Use it on your CI/CD

### GitHub Actions

```yaml
jobs:
  tests:
    runs-on: ubuntu-latest
    container: happones/laravel-ci-image:8.4
    services:
      mysql:
        image: mysql:8.4
        env:
          MYSQL_ROOT_PASSWORD: password
          MYSQL_DATABASE: testing
    env:
      DB_CONNECTION: mysql
      DB_HOST: mysql
      DB_USERNAME: root
      DB_PASSWORD: password
    steps:
      - uses: actions/checkout@v7
      - run: composer install --no-progress --prefer-dist
      - run: npm ci && npm run build
      - run: php artisan test --parallel
```

### GitLab CI/CD

```yaml
tests:
  image: happones/laravel-ci-image:8.4
  services:
    - name: mysql:8.4
      alias: mysql
  variables:
    MYSQL_ROOT_PASSWORD: password
    MYSQL_DATABASE: testing
    DB_CONNECTION: mysql
    DB_HOST: mysql
    DB_USERNAME: root
    DB_PASSWORD: password
  cache:
    key:
      files: [composer.lock, package-lock.json]
    paths: [vendor/, node_modules/]
  script:
    - composer install --no-progress --prefer-dist
    - npm ci && npm run build
    - php artisan test --parallel
```

### Bitbucket Pipelines

```yaml
image: happones/laravel-ci-image:8.4

definitions:
  caches:
    composer-home: /composer/cache   # the image's COMPOSER_HOME
  services:
    mysql:
      image: mysql:8.4
      variables:
        MYSQL_ROOT_PASSWORD: password
        MYSQL_DATABASE: testing

pipelines:
  default:
    - step:
        name: Tests
        services: [mysql]
        caches: [composer-home, node]
        script:
          - composer install --no-progress --prefer-dist
          - npm ci && npm run build
          - DB_CONNECTION=mysql DB_HOST=127.0.0.1 DB_USERNAME=root DB_PASSWORD=password php artisan test --parallel
```

### CircleCI

```yaml
version: 2.1
jobs:
  tests:
    docker:
      - image: happones/laravel-ci-image:8.4
      - image: mysql:8.4
        environment:
          MYSQL_ROOT_PASSWORD: password
          MYSQL_DATABASE: testing
    environment:
      DB_CONNECTION: mysql
      DB_HOST: 127.0.0.1
      DB_USERNAME: root
      DB_PASSWORD: password
    steps:
      - checkout
      - run: composer install --no-progress --prefer-dist
      - run: npm ci && npm run build
      - run: php artisan test --parallel
workflows:
  ci:
    jobs: [tests]
```

### Azure Pipelines

```yaml
pool:
  vmImage: ubuntu-latest

container: happones/laravel-ci-image:8.4

services:
  mysql: mysql

resources:
  containers:
    - container: mysql
      image: mysql:8.4
      env:
        MYSQL_ROOT_PASSWORD: password
        MYSQL_DATABASE: testing

variables:
  DB_CONNECTION: mysql
  DB_HOST: mysql
  DB_USERNAME: root
  DB_PASSWORD: password

steps:
  - script: composer install --no-progress --prefer-dist
  - script: npm ci && npm run build
  - script: php artisan test --parallel
```

### Jenkins

```groovy
pipeline {
  agent { docker { image 'happones/laravel-ci-image:8.4' } }
  stages {
    stage('Install') { steps { sh 'composer install --no-progress --prefer-dist && npm ci' } }
    stage('Build')   { steps { sh 'npm run build' } }
    stage('Test')    { steps { sh 'php artisan test --parallel' } }
  }
}
```

### Woodpecker / Drone

```yaml
steps:
  tests:
    image: happones/laravel-ci-image:8.4
    environment:
      DB_CONNECTION: sqlite
      DB_DATABASE: ":memory:"
    commands:
      - composer install --no-progress --prefer-dist
      - npm ci && npm run build
      - php artisan test --parallel
```

## Recipes

### Parallel tests

`php artisan test --parallel` creates one database per process
(`testing_test_1`, `testing_test_2`, …), so the database user needs permission
to create databases. With the official MySQL image, connect as `root`, or grant
`testing%` to your user. Match `--processes` to the CPUs of your runner:

```bash
php artisan test --parallel --processes="$(nproc)"
```

### Schema dump

Loading [`php artisan schema:dump`](https://laravel.com/docs/migrations#squashing-migrations)
output instead of running hundreds of migrations makes the first test of every
process much faster. Laravel loads the dump with the `mysql` / `psql` clients,
which are included and work against MySQL 8.x, MariaDB and PostgreSQL. Data
that migrations insert is not in the dump: write it again on the
`Illuminate\Database\Events\SchemaLoaded` event.

### Code coverage

PCOV is loaded and enabled:

```bash
php artisan test --coverage --min=80
```

Turn it off where you do not need it (a little faster): `PHP_PCOV_ENABLED=0`.

### Browser tests

Use a `-browser` tag.

**Laravel Dusk** — use the bundled ChromeDriver (it matches the bundled
Chromium and also exists for arm64, where Dusk cannot download one):

```bash
chromedriver --port=9515 &
php artisan serve --host=127.0.0.1 --port=8000 &
DUSK_DRIVER_URL=http://127.0.0.1:9515 APP_URL=http://127.0.0.1:8000 php artisan dusk
```

In `tests/DuskTestCase.php`, skip `startChromeDriver()` when `DUSK_DRIVER_URL`
is set, and add `--headless=new`, `--no-sandbox` and `--disable-dev-shm-usage`
to the Chrome options (containers run as root and have a small `/dev/shm`).

**Pest browser tests / Playwright** — the system libraries are installed, so
installing the browser your project's Playwright version expects needs no root
and no apt:

```bash
npx playwright install chromium
./vendor/bin/pest
```

Or reuse the bundled Chromium (`CHROME_BIN=/usr/bin/chromium`) through
Playwright's `executablePath`.

### Caching

The image does not change your project paths; cache what your CI supports:

| What | Path |
| --- | --- |
| Composer downloads | `$COMPOSER_HOME/cache` (`/composer/cache`), or `vendor/` keyed on `composer.lock` |
| npm | `~/.npm`, or `node_modules/` keyed on `package-lock.json` |
| pnpm store | set `pnpm_config_store_dir=.cache/pnpm` (pnpm 11+ ignores `npm_config_*`) and cache `.cache/pnpm` |
| Playwright browsers | `~/.cache/ms-playwright` |

### Deploying over SSH

`openssh-client`, `rsync` and Composer are included, so tools such as
[Laravel Envoy](https://laravel.com/docs/envoy) or
[Deployer](https://deployer.org) run as they are:

```bash
eval "$(ssh-agent -s)" && echo "$SSH_PRIVATE_KEY" | ssh-add -
composer global require laravel/envoy && envoy run deploy
```

## Runtime configuration (environment variables)

Set them on the job; no rebuild needed. The PHP ones are read by
`/usr/local/etc/php/conf.d/zz-ci.ini` (PHP 8.3+ supports defaults in ini files).

| Variable | Default | Effect |
| --- | --- | --- |
| `PHP_MEMORY_LIMIT` | `-1` | `memory_limit` |
| `PHP_OPCACHE_ENABLE_CLI` | `1` | OPcache for CLI scripts (tests, artisan) |
| `PHP_PCOV_ENABLED` | `1` | PCOV code coverage driver |
| `PHP_DISPLAY_ERRORS` | `stderr` | `display_errors` |
| `PHP_UPLOAD_MAX_FILESIZE` | `100M` | `upload_max_filesize` |
| `PHP_POST_MAX_SIZE` | `100M` | `post_max_size` |
| `TZ` | `UTC` | System time zone and `date.timezone` |
| `COMPOSER_HOME` | `/composer` | Composer home; global binaries in `/composer/vendor/bin` are on `PATH` |
| `COMPOSER_ALLOW_SUPERUSER` | `1` | Composer runs as root without warnings |
| `COREPACK_ENABLE_DOWNLOAD_PROMPT` | `0` | Corepack downloads the pinned pnpm/yarn without asking |
| `CHROME_BIN` (browser) | `/usr/bin/chromium` | Chromium path for Dusk, Puppeteer and Playwright |
| `CHROMEDRIVER_BIN` (browser) | `/usr/bin/chromedriver` | ChromeDriver path |

## Build your own variant (build arguments)

```bash
git clone https://github.com/happones/laravel-ci-image.git && cd laravel-ci-image

docker buildx build --target base \
  --build-arg PHP_VERSION=8.4 \
  --build-arg EXTRA_PHP_EXTENSIONS="imagick xdebug soap" \
  --build-arg EXTRA_APT_PACKAGES="ghostscript poppler-utils" \
  -t my/laravel-ci:8.4 .
```

| Argument | Default | Description |
| --- | --- | --- |
| `PHP_VERSION` | `8.4` | PHP version of the official `php:<version>-cli` image (`8.3`, `8.4`, `8.5`, or a patch such as `8.4.15`) |
| `NODE_VERSION` | `24` | Node.js major (or exact) version, copied from the official `node` image |
| `DEBIAN_RELEASE` | `trixie` | Debian release of both base images (`trixie`, `bookworm`) |
| `COMPOSER_VERSION` | `2` | Tag of the official `composer` image (`2`, `2.8`, `latest`) |
| `PHP_EXTENSION_INSTALLER_VERSION` | `2` | Tag of [`mlocati/php-extension-installer`](https://github.com/mlocati/docker-php-extension-installer) |
| `PHP_EXTENSIONS` | `bcmath exif gd gmp intl opcache pcntl pcov pdo_mysql pdo_pgsql pgsql redis sockets zip` | Extensions installed; replace the list to slim the image |
| `EXTRA_PHP_EXTENSIONS` | _(empty)_ | Extensions added to the list, with any [installer syntax](https://github.com/mlocati/docker-php-extension-installer#supported-php-extensions) (`imagick`, `xdebug`, `swoole`, `mongodb-1.20.0`…) |
| `EXTRA_APT_PACKAGES` | _(empty)_ | Debian packages added to the image |
| `PNPM_VERSION` | _(empty)_ | Pre-install a pnpm version globally (`10`, `10.18.0`); otherwise Corepack uses the one in `package.json` |
| `PLAYWRIGHT_VERSION` (browser) | `1` | Playwright version whose system libraries are installed |

Targets: `base` and `browser`. Every combination can also be built with
`docker buildx bake` (see [`docker-bake.hcl`](docker-bake.hcl)) or `make`
(see [CONTRIBUTING](CONTRIBUTING.md)).

## Verify the image

Every published image is signed keylessly with [Sigstore](https://www.sigstore.dev)
from this repository's workflow:

```bash
cosign verify happones/laravel-ci-image:8.4 \
  --certificate-identity-regexp '^https://github.com/happones/laravel-ci-image/\.github/workflows/build\.yml@refs/(heads/main|tags/v.+)$' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

Its software bill of materials (SPDX) and build provenance (SLSA) are attached:

```bash
docker buildx imagetools inspect happones/laravel-ci-image:8.4 --format '{{ json .SBOM }}'
docker buildx imagetools inspect happones/laravel-ci-image:8.4 --format '{{ json .Provenance }}'
```

## How it is built and released

```mermaid
flowchart LR
  A[push / pull request] --> L[Lint<br/>hadolint · docker build --check<br/>shellcheck · actionlint]
  L --> B[Build 3 PHP × 2 variants<br/>on amd64 and arm64 runners]
  B --> T[Smoke test<br/>+ Laravel app on SQLite, MySQL, PostgreSQL]
  T --> S[Vulnerability scan]
  S -->|tag v*, weekly, manual| P[Push by digest<br/>SBOM + provenance]
  P --> M[Multi-arch manifests<br/>and tags]
  M --> C[Cosign signature]
  C -->|tag v*| R[GitHub release<br/>Docker Hub description]
```

- **Pull requests and pushes** build and test every image; nothing is published.
- **A version tag** (`v1.2.0`) publishes the release tags and moves the rolling ones.
- **Every Monday** the rolling tags are rebuilt with the latest base images.
- GitHub Actions are pinned to commit SHAs and kept current by Dependabot.

Publishing needs two repository secrets, `DOCKERHUB_USERNAME` and
`DOCKERHUB_TOKEN` (a Docker Hub access token with read, write and delete
scope), and optionally the variable `DOCKERHUB_IMAGE` (default
`happones/laravel-ci-image`).

## Contributing

Contributions are welcome. Read the [contributing guide](CONTRIBUTING.md) and
the [Code of Conduct](CODE_OF_CONDUCT.md). Translations of this README are
welcome too: see [adding a translation](CONTRIBUTING.md#adding-a-translation-of-the-readme).

## Security

See the [security policy](SECURITY.md). Report vulnerabilities privately through
[GitHub Security Advisories](https://github.com/happones/laravel-ci-image/security/advisories/new).

## License

[MIT](LICENSE) © happones
