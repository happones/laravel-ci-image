# Contributing

Thanks for helping. Please read the [Code of Conduct](CODE_OF_CONDUCT.md) first.

## Local workflow

Requirements: Docker with Buildx.

```bash
make build PHP_VERSION=8.4            # base image
make build PHP_VERSION=8.4 TARGET=browser
make smoke PHP_VERSION=8.4            # what every image must provide
make integration PHP_VERSION=8.4      # a Laravel app on SQLite, MySQL and PostgreSQL
make test PHP_VERSION=8.4             # all of the above
make lint                             # hadolint, docker build --check, shellcheck, actionlint
```

## Rules

- Every tool or extension added to the image gets a check in `tests/smoke.sh`.
- Every new build argument, tag or environment variable is documented in
  `README.md` **and** in every translation (`README.es.md`, …).
- GitHub Actions are pinned to a full commit SHA with the version in a comment.
  Dependabot keeps them current.
- Add an entry to `CHANGELOG.md` under "Unreleased".

## Adding a translation of the README

1. Copy `README.md` to `README.<language code>.md` (for example `README.pt-BR.md`).
2. Translate it, keeping every code block and table identical.
3. Add the language to the switcher line at the top of every README.

## Releasing

Releases follow [Semantic Versioning](https://semver.org) and are cut by pushing
a tag:

```bash
git tag -s v1.2.0 -m "v1.2.0"
git push origin v1.2.0
```

The workflow builds and tests every image on amd64 and arm64, publishes them to
Docker Hub, signs them, creates the GitHub release and updates the Docker Hub
description.
