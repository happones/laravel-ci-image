<div align="center">

# laravel-ci

**Ein schnelles, getestetes und signiertes Docker-Image für Laravel- und PHP-Pipelines auf jeder CI/CD-Plattform.**

PHP 8.3 · 8.4 · 8.5 — Composer — Node.js 24 (npm, pnpm, yarn) — MySQL-, PostgreSQL- und SQLite-Clients — Chromium für Dusk und Playwright

[English](README.md) · [Español](README.es.md) · [简体中文](README.zh-CN.md) · [Português (Brasil)](README.pt-BR.md) · **Deutsch** · [日本語](README.ja.md) · [Français](README.fr.md)

[![Build](https://github.com/happones/laravel-ci-image/actions/workflows/build.yml/badge.svg)](https://github.com/happones/laravel-ci-image/actions/workflows/build.yml)
[![Release](https://img.shields.io/github/v/release/happones/laravel-ci-image?sort=semver)](https://github.com/happones/laravel-ci-image/releases)
[![Docker Pulls](https://img.shields.io/docker/pulls/happones/laravel-ci-image?logo=docker&logoColor=white)](https://hub.docker.com/r/happones/laravel-ci-image)
[![Image size](https://img.shields.io/docker/image-size/happones/laravel-ci-image/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/happones/laravel-ci-image/tags)
<br>
[![PHP](https://img.shields.io/badge/PHP-8.3%20%7C%208.4%20%7C%208.5-777BB4?logo=php&logoColor=white)](#tags)
[![Node.js](https://img.shields.io/badge/Node.js-24%20LTS-5FA04E?logo=nodedotjs&logoColor=white)](#was-enthalten-ist)
[![Platforms](https://img.shields.io/badge/platforms-amd64%20%7C%20arm64-2496ED?logo=docker&logoColor=white)](#tags)
[![Signed with Sigstore](https://img.shields.io/badge/signed-Sigstore-7B3FE4?logo=sigstore&logoColor=white)](#image-verifizieren)
[![License: MIT](https://img.shields.io/github/license/happones/laravel-ci-image)](LICENSE)
[![Contributor Covenant](https://img.shields.io/badge/Contributor%20Covenant-2.1-4baaaa.svg)](CODE_OF_CONDUCT.md)

</div>

---

## Inhalt

- [Warum](#warum)
- [Schnellstart](#schnellstart)
- [Tags](#tags)
- [Was enthalten ist](#was-enthalten-ist)
- [In deiner CI/CD verwenden](#in-deiner-cicd-verwenden)
- [Rezepte](#rezepte)
- [Laufzeitkonfiguration](#laufzeitkonfiguration)
- [Eigene Variante bauen](#eigene-variante-bauen)
- [Image verifizieren](#image-verifizieren)
- [Wie gebaut und veröffentlicht wird](#wie-gebaut-und-veröffentlicht-wird)
- [Mitwirken](#mitwirken) · [Sicherheit](#sicherheit) · [Lizenz](#lizenz)

## Warum

Die meisten Laravel-Pipelines installieren bei jedem Lauf zuerst PHP-Erweiterungen, Node.js und
Datenbank-Clients. Allein das Kompilieren von `gd`, `intl` oder `redis` dauert auf einem geteilten
Runner Minuten – und das in jedem Job aufs Neue.

`laravel-ci` bringt all das fertig mit:

- **Schnell** — in deinen Jobs muss nichts installiert werden: Erweiterungen, Composer, Node.js
  und Clients sind bereits da.
- **Vollständig** — alles, was eine Laravel-App für Linting, Typprüfung, Tests (auf SQLite, MySQL
  oder PostgreSQL), Asset-Builds, Browser-Tests und Deployments braucht.
- **Getestet** — jedes Image wird vor der Veröffentlichung mit einer frischen Laravel-App auf
  SQLite, MySQL 8.4 und PostgreSQL 17 geprüft.
- **Aktuell** — wöchentlich neu gebaut auf den neuesten offiziellen `php`- und `node`-Images und
  den Debian-Sicherheitsupdates.
- **Vertrauenswürdig** — Multi-Arch (amd64 und arm64, nativ gebaut), mit Sigstore signiert, mit
  SBOM und Build-Provenienz.
- **Portabel** — ein ganz normales Docker-Image: GitHub Actions, GitLab, Bitbucket, CircleCI,
  Azure, Jenkins, Woodpecker, Drone oder dein Laptop.

## Schnellstart

```bash
docker run --rm -it -v "$PWD:/app" -w /app happones/laravel-ci-image:8.4 bash
```

```bash
composer install && php artisan test
npm ci && npm run build
```

## Tags

Die Images werden auf Docker Hub als
[`happones/laravel-ci-image`](https://hub.docker.com/r/happones/laravel-ci-image) für
`linux/amd64` und `linux/arm64` veröffentlicht.

| Tag | PHP | Variante | Art |
| --- | --- | --- | --- |
| `8.5`, `latest` | 8.5 | base | rollierend |
| `8.4` | 8.4 | base | rollierend |
| `8.3` | 8.3 | base | rollierend |
| `8.5-browser`, `browser` | 8.5 | browser | rollierend |
| `8.4-browser` | 8.4 | browser | rollierend |
| `8.3-browser` | 8.3 | browser | rollierend |
| `8.4-1.0.0`, `8.4-1.0` | 8.4 | base | Release |
| `8.4-browser-1.0.0`, `8.4-browser-1.0` | 8.4 | browser | Release |

- **Rollierende Tags** (`8.4`, `8.4-browser`, `latest`) wandern mit jedem Release und dem
  wöchentlichen Rebuild mit und enthalten daher immer das neueste PHP-Patch-Release und die
  Sicherheitsupdates. Nutze sie, wenn du aktuell bleiben willst.
- **Release-Tags** (`8.4-1.0.0`) ändern sich nie. Nutze sie – oder fixiere den Digest
  (`happones/laravel-ci-image:8.4@sha256:…`) –, wenn du reproduzierbare Builds brauchst.
- **Varianten**: `base` deckt fast jede Pipeline ab; `browser` ergänzt Chromium für Laravel Dusk,
  Pest-Browsertests und Playwright (unkomprimiert etwa 0,8 GB mehr).

## Was enthalten ist

| | `base` | `browser` |
| --- | :---: | :---: |
| Debian 13 (trixie) | ✅ | ✅ |
| PHP 8.3 / 8.4 / 8.5 (offizielles `php:*-cli`-Image) | ✅ | ✅ |
| Composer 2 | ✅ | ✅ |
| Node.js 24 LTS, npm, npx | ✅ | ✅ |
| Corepack mit `pnpm` und `yarn` | ✅ | ✅ |
| MySQL/MariaDB-Client (`mysql`, `mysqldump`) | ✅ | ✅ |
| PostgreSQL-17-Client (`psql`, `pg_dump`) | ✅ | ✅ |
| SQLite 3 | ✅ | ✅ |
| git, curl, jq, rsync, openssh-client, zip, unzip, xz, gnupg, librsvg2-bin (`rsvg-convert`) | ✅ | ✅ |
| Chromium und ChromeDriver (gleiche Version) | | ✅ |
| Playwright-Systembibliotheken, Schriften (Liberation, Noto Emoji), Xvfb | | ✅ |

**PHP-Erweiterungen**: `bcmath`, `ctype`, `curl`, `dom`, `exif`, `fileinfo`, `filter`, `gd`,
`gmp`, `iconv`, `intl`, `mbstring`, `opcache`, `openssl`, `pcntl`, `pcov`, `pdo_mysql`,
`pdo_pgsql`, `pdo_sqlite`, `pgsql`, `redis`, `session`, `sockets`, `sodium`, `sqlite3`,
`tokenizer`, `xml`, `zip`, `zlib`. Du brauchst eine weitere? Nutze `EXTRA_PHP_EXTENSIONS`
(siehe [Build-Argumente](#eigene-variante-bauen)).

**PHP-Einstellungen** für CI: kein Speicher- oder Zeitlimit, OPcache in der CLI, UTC, Fehler auf
stderr. Jede davon lässt sich pro Job über eine
[Umgebungsvariable](#laufzeitkonfiguration) ändern.

## In deiner CI/CD verwenden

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

## Rezepte

### Parallele Tests

`php artisan test --parallel` legt pro Prozess eine Datenbank an (`testing_test_1`,
`testing_test_2`, …), der Datenbanknutzer braucht also das Recht, Datenbanken zu erstellen. Mit
dem offiziellen MySQL-Image verbindest du dich als `root` oder gibst deinem Nutzer `testing%`.
Passe `--processes` an die CPUs deines Runners an:

```bash
php artisan test --parallel --processes="$(nproc)"
```

### Schema-Dump

Das Laden der Ausgabe von
[`php artisan schema:dump`](https://laravel.com/docs/migrations#squashing-migrations) statt
hunderter Migrationen macht den ersten Test jedes Prozesses deutlich schneller. Laravel lädt den
Dump mit den Clients `mysql` / `psql`, die enthalten sind und mit MySQL 8.x, MariaDB und
PostgreSQL funktionieren. Daten, die Migrationen einfügen, stehen nicht im Dump: Schreibe sie im
Event `Illuminate\Database\Events\SchemaLoaded` erneut.

### Code-Coverage

PCOV ist geladen und aktiv:

```bash
php artisan test --coverage --min=80
```

Schalte es dort ab, wo du es nicht brauchst (etwas schneller): `PHP_PCOV_ENABLED=0`.

### Browser-Tests

Verwende einen `-browser`-Tag.

**Laravel Dusk** — nutze den mitgelieferten ChromeDriver (er passt zum mitgelieferten Chromium und
existiert auch für arm64, wo Dusk keinen herunterladen kann):

```bash
chromedriver --port=9515 &
php artisan serve --host=127.0.0.1 --port=8000 &
DUSK_DRIVER_URL=http://127.0.0.1:9515 APP_URL=http://127.0.0.1:8000 php artisan dusk
```

Überspringe in `tests/DuskTestCase.php` den Aufruf `startChromeDriver()`, wenn `DUSK_DRIVER_URL`
gesetzt ist, und ergänze die Chrome-Optionen um `--headless=new`, `--no-sandbox` und
`--disable-dev-shm-usage` (Container laufen als root und haben ein kleines `/dev/shm`).

**Pest-Browsertests / Playwright** — die Systembibliotheken sind installiert, daher braucht die
Installation des Browsers, den die Playwright-Version deines Projekts erwartet, weder root noch apt:

```bash
npx playwright install chromium
./vendor/bin/pest
```

Oder verwende das mitgelieferte Chromium (`CHROME_BIN=/usr/bin/chromium`) über Playwrights
`executablePath`.

### Caching

Das Image ändert die Pfade deines Projekts nicht; cache, was deine CI unterstützt:

| Was | Pfad |
| --- | --- |
| Composer-Downloads | `$COMPOSER_HOME/cache` (`/composer/cache`) oder `vendor/` mit `composer.lock` als Schlüssel |
| npm | `~/.npm` oder `node_modules/` mit `package-lock.json` als Schlüssel |
| pnpm-Store | `pnpm_config_store_dir=.cache/pnpm` setzen (pnpm 11+ ignoriert `npm_config_*`) und `.cache/pnpm` cachen |
| Playwright-Browser | `~/.cache/ms-playwright` |

### Deployment über SSH

`openssh-client`, `rsync` und Composer sind enthalten, daher laufen Tools wie
[Laravel Envoy](https://laravel.com/docs/envoy) oder [Deployer](https://deployer.org) direkt:

```bash
eval "$(ssh-agent -s)" && echo "$SSH_PRIVATE_KEY" | ssh-add -
composer global require laravel/envoy && envoy run deploy
```

## Laufzeitkonfiguration

Setze diese Umgebungsvariablen im Job; ein Neubau ist nicht nötig. Die PHP-Variablen liest
`/usr/local/etc/php/conf.d/zz-ci.ini` (PHP 8.3+ unterstützt Standardwerte in ini-Dateien).

| Variable | Standard | Wirkung |
| --- | --- | --- |
| `PHP_MEMORY_LIMIT` | `-1` | `memory_limit` |
| `PHP_OPCACHE_ENABLE_CLI` | `1` | OPcache für CLI-Skripte (Tests, artisan) |
| `PHP_PCOV_ENABLED` | `1` | PCOV-Coverage-Treiber |
| `PHP_DISPLAY_ERRORS` | `stderr` | `display_errors` |
| `PHP_UPLOAD_MAX_FILESIZE` | `100M` | `upload_max_filesize` |
| `PHP_POST_MAX_SIZE` | `100M` | `post_max_size` |
| `TZ` | `UTC` | Systemzeitzone und `date.timezone` |
| `COMPOSER_HOME` | `/composer` | Composer-Home; globale Binaries in `/composer/vendor/bin` liegen im `PATH` |
| `COMPOSER_ALLOW_SUPERUSER` | `1` | Composer läuft als root ohne Warnungen |
| `COREPACK_ENABLE_DOWNLOAD_PROMPT` | `0` | Corepack lädt die festgelegte pnpm/yarn-Version ohne Nachfrage |
| `CHROME_BIN` (browser) | `/usr/bin/chromium` | Chromium-Pfad für Dusk, Puppeteer und Playwright |
| `CHROMEDRIVER_BIN` (browser) | `/usr/bin/chromedriver` | ChromeDriver-Pfad |

## Eigene Variante bauen

```bash
git clone https://github.com/happones/laravel-ci-image.git && cd laravel-ci-image

docker buildx build --target base \
  --build-arg PHP_VERSION=8.4 \
  --build-arg EXTRA_PHP_EXTENSIONS="imagick xdebug soap" \
  --build-arg EXTRA_APT_PACKAGES="ghostscript poppler-utils" \
  -t my/laravel-ci:8.4 .
```

| Argument | Standard | Beschreibung |
| --- | --- | --- |
| `PHP_VERSION` | `8.4` | PHP-Version des offiziellen Images `php:<version>-cli` (`8.3`, `8.4`, `8.5` oder ein Patch wie `8.4.15`) |
| `NODE_VERSION` | `24` | Node.js-Hauptversion (oder exakte Version), aus dem offiziellen `node`-Image kopiert |
| `DEBIAN_RELEASE` | `trixie` | Debian-Release beider Basis-Images (`trixie`, `bookworm`) |
| `COMPOSER_VERSION` | `2` | Tag des offiziellen `composer`-Images (`2`, `2.8`, `latest`) |
| `PHP_EXTENSION_INSTALLER_VERSION` | `2` | Tag von [`mlocati/php-extension-installer`](https://github.com/mlocati/docker-php-extension-installer) |
| `PHP_EXTENSIONS` | `bcmath exif gd gmp intl opcache pcntl pcov pdo_mysql pdo_pgsql pgsql redis sockets zip` | Installierte Erweiterungen; ersetze die Liste, um das Image zu verschlanken |
| `EXTRA_PHP_EXTENSIONS` | _(leer)_ | Zusätzliche Erweiterungen in beliebiger [Installer-Syntax](https://github.com/mlocati/docker-php-extension-installer#supported-php-extensions) (`imagick`, `xdebug`, `swoole`, `mongodb-1.20.0`…) |
| `EXTRA_APT_PACKAGES` | _(leer)_ | Zusätzliche Debian-Pakete |
| `PNPM_VERSION` | _(leer)_ | Installiert eine pnpm-Version global vor (`10`, `10.18.0`); sonst nutzt Corepack die aus `package.json` |
| `PLAYWRIGHT_VERSION` (browser) | `1` | Playwright-Version, deren Systembibliotheken installiert werden |

Targets: `base` und `browser`. Alle Kombinationen lassen sich auch mit `docker buildx bake`
(siehe [`docker-bake.hcl`](docker-bake.hcl)) oder `make` (siehe [CONTRIBUTING](CONTRIBUTING.md))
bauen.

## Image verifizieren

Jedes veröffentlichte Image wird schlüssellos mit [Sigstore](https://www.sigstore.dev) aus dem
Workflow dieses Repositorys signiert:

```bash
cosign verify happones/laravel-ci-image:8.4 \
  --certificate-identity-regexp '^https://github.com/happones/laravel-ci-image/\.github/workflows/build\.yml@refs/(heads/main|tags/v.+)$' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

Die Software-Stückliste (SBOM, SPDX) und die Build-Provenienz (SLSA) sind angehängt:

```bash
docker buildx imagetools inspect happones/laravel-ci-image:8.4 --format '{{ json .SBOM }}'
docker buildx imagetools inspect happones/laravel-ci-image:8.4 --format '{{ json .Provenance }}'
```

## Wie gebaut und veröffentlicht wird

```mermaid
flowchart LR
  A[push / pull request] --> L[Lint<br/>hadolint · docker build --check<br/>shellcheck · actionlint]
  L --> B[Build: 3 PHP × 2 Varianten<br/>auf amd64- und arm64-Runnern]
  B --> T[Smoke-Test<br/>+ Laravel-App auf SQLite, MySQL, PostgreSQL]
  T --> S[Schwachstellen-Scan]
  S -->|Tag v*, wöchentlich, manuell| P[Push per Digest<br/>SBOM + Provenienz]
  P --> M[Multi-Arch-Manifeste<br/>und Tags]
  M --> C[Cosign-Signatur]
  C -->|Tag v*| R[GitHub-Release<br/>Docker-Hub-Beschreibung]
```

- **Pull Requests und Pushes** bauen und testen alle Images; veröffentlicht wird nichts.
- **Ein Versions-Tag** (`v1.2.0`) veröffentlicht die Release-Tags und verschiebt die rollierenden.
- **Jeden Montag** werden die rollierenden Tags mit den neuesten Basis-Images neu gebaut.
- GitHub Actions sind auf Commit-SHAs fixiert und werden von Dependabot aktuell gehalten.

Zum Veröffentlichen braucht es zwei Repository-Secrets, `DOCKERHUB_USERNAME` und
`DOCKERHUB_TOKEN` (ein Docker-Hub-Access-Token mit Lese-, Schreib- und Löschrecht), und optional
die Variable `DOCKERHUB_IMAGE` (Standard `happones/laravel-ci-image`).

## Mitwirken

Beiträge sind willkommen. Lies den [Leitfaden für Beiträge](CONTRIBUTING.md) und den
[Verhaltenskodex](CODE_OF_CONDUCT.md). Auch Übersetzungen dieses README sind willkommen: siehe
[Übersetzung hinzufügen](CONTRIBUTING.md#adding-a-translation-of-the-readme).

## Sicherheit

Siehe die [Sicherheitsrichtlinie](SECURITY.md). Melde Schwachstellen vertraulich über
[GitHub Security Advisories](https://github.com/happones/laravel-ci-image/security/advisories/new).

## Lizenz

[MIT](LICENSE) © happones
