# Changelog

All notable changes to this project are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses
[Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.1.0] - 2026-12-17

### Added

- `librsvg2-bin` (`rsvg-convert`) in every image, to convert SVG files to PNG, PDF
  and other formats.

## [1.0.2] - 2026-12-08

### Added

- README in Simplified Chinese, Brazilian Portuguese, German, Japanese and French,
  with a seven-language switcher at the top of every README.

## [1.0.1] - 2026-12-08

### Fixed

- The README (English and Spanish), its badges and examples, the bake file and
  the issue template name the published image, `happones/laravel-ci-image`
  (they said `happones/laravel-ci`). The images are the same as 1.0.0.
- GitHub Actions pinned to the commit of their release tag (Dependabot).

### Added

- Docker's own Dockerfile linter (`docker buildx build --check`) in CI and
  `make lint`, with `check=error=true`.

## [1.0.0] - 2026-12-08

### Added

- `base` image: PHP 8.3, 8.4 and 8.5 on Debian 13 (trixie) with bcmath, exif,
  gd, gmp, intl, opcache, pcntl, pcov, pdo_mysql, pdo_pgsql, pgsql, redis,
  sockets and zip; Composer 2; Node.js 24 with npm and Corepack (pnpm, yarn);
  MySQL/MariaDB, PostgreSQL and SQLite clients; git, curl, jq, rsync, ssh, zip.
- `browser` image: `base` plus Chromium, ChromeDriver, fonts and Playwright's
  system libraries, for Laravel Dusk, Pest browser tests and Playwright.
- Runtime PHP settings through environment variables (`PHP_MEMORY_LIMIT`,
  `PHP_OPCACHE_ENABLE_CLI`, `PHP_PCOV_ENABLED`, …).
- Multi-arch images (linux/amd64, linux/arm64) built on native runners, tested
  with a real Laravel application, signed with Sigstore, with SBOM and
  provenance attestations; weekly rebuilds.

[Unreleased]: https://github.com/happones/laravel-ci-image/compare/v1.1.0...HEAD
[1.1.0]: https://github.com/happones/laravel-ci-image/compare/v1.0.2...v1.1.0
[1.0.2]: https://github.com/happones/laravel-ci-image/compare/v1.0.1...v1.0.2
[1.0.1]: https://github.com/happones/laravel-ci-image/compare/v1.0.0...v1.0.1
[1.0.0]: https://github.com/happones/laravel-ci-image/releases/tag/v1.0.0
