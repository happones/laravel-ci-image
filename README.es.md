<div align="center">

# laravel-ci

**Una imagen Docker rápida, probada y firmada para correr pipelines de Laravel y PHP en cualquier CI/CD.**

PHP 8.3 · 8.4 · 8.5 — Composer — Node.js 24 (npm, pnpm, yarn) — clientes de MySQL, PostgreSQL y SQLite — Chromium para Dusk y Playwright

[English](README.md) · **Español** · [简体中文](README.zh-CN.md) · [Português (Brasil)](README.pt-BR.md) · [Deutsch](README.de.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[![Build](https://github.com/happones/laravel-ci-image/actions/workflows/build.yml/badge.svg)](https://github.com/happones/laravel-ci-image/actions/workflows/build.yml)
[![Release](https://img.shields.io/github/v/release/happones/laravel-ci-image?sort=semver)](https://github.com/happones/laravel-ci-image/releases)
[![Docker Pulls](https://img.shields.io/docker/pulls/happones/laravel-ci-image?logo=docker&logoColor=white)](https://hub.docker.com/r/happones/laravel-ci-image)
[![Image size](https://img.shields.io/docker/image-size/happones/laravel-ci-image/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/happones/laravel-ci-image/tags)
<br>
[![PHP](https://img.shields.io/badge/PHP-8.3%20%7C%208.4%20%7C%208.5-777BB4?logo=php&logoColor=white)](#tags)
[![Node.js](https://img.shields.io/badge/Node.js-24%20LTS-5FA04E?logo=nodedotjs&logoColor=white)](#qué-incluye)
[![Platforms](https://img.shields.io/badge/platforms-amd64%20%7C%20arm64-2496ED?logo=docker&logoColor=white)](#tags)
[![Signed with Sigstore](https://img.shields.io/badge/signed-Sigstore-7B3FE4?logo=sigstore&logoColor=white)](#verifica-la-imagen)
[![License: MIT](https://img.shields.io/github/license/happones/laravel-ci-image)](LICENSE)
[![Contributor Covenant](https://img.shields.io/badge/Contributor%20Covenant-2.1-4baaaa.svg)](CODE_OF_CONDUCT.md)

</div>

---

## Contenido

- [Por qué](#por-qué)
- [Inicio rápido](#inicio-rápido)
- [Tags](#tags)
- [Qué incluye](#qué-incluye)
- [Úsala en tu CI/CD](#úsala-en-tu-cicd)
  - [GitHub Actions](#github-actions) · [GitLab CI/CD](#gitlab-cicd) · [Bitbucket Pipelines](#bitbucket-pipelines) · [CircleCI](#circleci) · [Azure Pipelines](#azure-pipelines) · [Jenkins](#jenkins) · [Woodpecker / Drone](#woodpecker--drone)
- [Recetas](#recetas)
  - [Pruebas en paralelo](#pruebas-en-paralelo) · [Schema dump](#schema-dump) · [Cobertura de código](#cobertura-de-código) · [Pruebas de navegador](#pruebas-de-navegador) · [Caché](#caché) · [Deploy por SSH](#deploy-por-ssh)
- [Configuración en tiempo de ejecución (variables de entorno)](#configuración-en-tiempo-de-ejecución-variables-de-entorno)
- [Construye tu propia variante (build args)](#construye-tu-propia-variante-build-args)
- [Verifica la imagen](#verifica-la-imagen)
- [Cómo se construye y se publica](#cómo-se-construye-y-se-publica)
- [Contribuir](#contribuir) · [Seguridad](#seguridad) · [Licencia](#licencia)

## Por qué

Casi todos los pipelines de Laravel empiezan instalando extensiones de PHP,
Node.js y clientes de base de datos en cada corrida. Solo compilar `gd`, `intl`
o `redis` toma minutos en un runner compartido, y se repite en cada job.

`laravel-ci` trae todo eso listo:

- **Rápida** — nada que instalar en tus jobs: extensiones, Composer, Node.js y
  clientes ya están ahí.
- **Completa** — todo lo que una app Laravel necesita para lint, revisión de
  tipos, pruebas (en SQLite, MySQL o PostgreSQL), compilar assets, pruebas de
  navegador y deploy.
- **Probada** — cada imagen se prueba con una aplicación Laravel nueva en
  SQLite, MySQL 8.4 y PostgreSQL 17 antes de publicarse.
- **Al día** — se reconstruye cada semana sobre las últimas imágenes oficiales
  de `php` y `node` y los parches de seguridad de Debian.
- **Confiable** — multi-arquitectura (amd64 y arm64, construidas de forma
  nativa), firmada con Sigstore, con SBOM y procedencia del build adjuntos.
- **Portable** — una imagen Docker normal: GitHub Actions, GitLab, Bitbucket,
  CircleCI, Azure, Jenkins, Woodpecker, Drone o tu laptop.

## Inicio rápido

```bash
docker run --rm -it -v "$PWD:/app" -w /app happones/laravel-ci-image:8.4 bash
```

```bash
composer install && php artisan test
npm ci && npm run build
```

## Tags

Las imágenes se publican en Docker Hub como
[`happones/laravel-ci-image`](https://hub.docker.com/r/happones/laravel-ci-image), para
`linux/amd64` y `linux/arm64`.

| Tag | PHP | Variante | Tipo |
| --- | --- | --- | --- |
| `8.5`, `latest` | 8.5 | base | móvil |
| `8.4` | 8.4 | base | móvil |
| `8.3` | 8.3 | base | móvil |
| `8.5-browser`, `browser` | 8.5 | browser | móvil |
| `8.4-browser` | 8.4 | browser | móvil |
| `8.3-browser` | 8.3 | browser | móvil |
| `8.4-1.0.0`, `8.4-1.0` | 8.4 | base | release |
| `8.4-browser-1.0.0`, `8.4-browser-1.0` | 8.4 | browser | release |

- **Tags móviles** (`8.4`, `8.4-browser`, `latest`): se mueven con cada release y
  con la reconstrucción semanal, así que siempre traen el último parche de PHP y
  las correcciones de seguridad. Úsalos para estar al día.
- **Tags de release** (`8.4-1.0.0`): nunca se mueven. Úsalos, o fija el digest
  (`happones/laravel-ci-image:8.4@sha256:…`), cuando necesites builds reproducibles.
- **Variantes**: `base` cubre casi cualquier pipeline; `browser` agrega Chromium
  para Laravel Dusk, pruebas de navegador de Pest y Playwright (unos 0.8 GB más, sin comprimir).

## Qué incluye

| | `base` | `browser` |
| --- | :---: | :---: |
| Debian 13 (trixie) | ✅ | ✅ |
| PHP 8.3 / 8.4 / 8.5 (imagen oficial `php:*-cli`) | ✅ | ✅ |
| Composer 2 | ✅ | ✅ |
| Node.js 24 LTS, npm, npx | ✅ | ✅ |
| Corepack con `pnpm` y `yarn` | ✅ | ✅ |
| Cliente MySQL/MariaDB (`mysql`, `mysqldump`) | ✅ | ✅ |
| Cliente PostgreSQL 17 (`psql`, `pg_dump`) | ✅ | ✅ |
| SQLite 3 | ✅ | ✅ |
| git, curl, jq, rsync, openssh-client, zip, unzip, xz, gnupg, librsvg2-bin (`rsvg-convert`) | ✅ | ✅ |
| Chromium y ChromeDriver (misma versión) | | ✅ |
| Librerías de sistema de Playwright, fuentes (Liberation, Noto emoji), Xvfb | | ✅ |

**Extensiones de PHP**: `bcmath`, `ctype`, `curl`, `dom`, `exif`, `fileinfo`,
`filter`, `gd`, `gmp`, `iconv`, `intl`, `mbstring`, `opcache`, `openssl`,
`pcntl`, `pcov`, `pdo_mysql`, `pdo_pgsql`, `pdo_sqlite`, `pgsql`, `redis`,
`session`, `sockets`, `sodium`, `sqlite3`, `tokenizer`, `xml`, `zip`, `zlib`.
¿Necesitas otra? Usa `EXTRA_PHP_EXTENSIONS` (ver [build args](#construye-tu-propia-variante-build-args)).

**Ajustes de PHP** pensados para CI: sin límite de memoria ni de tiempo, OPcache
en la CLI, UTC y errores a stderr. Cada uno se cambia por job con una
[variable de entorno](#configuración-en-tiempo-de-ejecución-variables-de-entorno).

## Úsala en tu CI/CD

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

## Recetas

### Pruebas en paralelo

`php artisan test --parallel` crea una base de datos por proceso
(`testing_test_1`, `testing_test_2`, …), así que el usuario de la base necesita
permiso para crear bases. Con la imagen oficial de MySQL, conéctate como `root`
o dale `testing%` a tu usuario. Ajusta `--processes` a los CPU de tu runner:

```bash
php artisan test --parallel --processes="$(nproc)"
```

### Schema dump

Cargar el resultado de
[`php artisan schema:dump`](https://laravel.com/docs/migrations#squashing-migrations)
en lugar de correr cientos de migraciones hace mucho más rápida la primera prueba
de cada proceso. Laravel carga el dump con los clientes `mysql` / `psql`, que
vienen incluidos y funcionan con MySQL 8.x, MariaDB y PostgreSQL. Los datos que
insertan las migraciones no quedan en el dump: vuelve a escribirlos en el evento
`Illuminate\Database\Events\SchemaLoaded`.

### Cobertura de código

PCOV viene cargado y activo:

```bash
php artisan test --coverage --min=80
```

Apágalo donde no lo necesites (un poco más rápido): `PHP_PCOV_ENABLED=0`.

### Pruebas de navegador

Usa un tag `-browser`.

**Laravel Dusk** — usa el ChromeDriver incluido (coincide con el Chromium
incluido y también existe para arm64, donde Dusk no puede descargar uno):

```bash
chromedriver --port=9515 &
php artisan serve --host=127.0.0.1 --port=8000 &
DUSK_DRIVER_URL=http://127.0.0.1:9515 APP_URL=http://127.0.0.1:8000 php artisan dusk
```

En `tests/DuskTestCase.php`, omite `startChromeDriver()` cuando exista
`DUSK_DRIVER_URL` y agrega `--headless=new`, `--no-sandbox` y
`--disable-dev-shm-usage` a las opciones de Chrome (los contenedores corren como
root y tienen un `/dev/shm` pequeño).

**Pruebas de navegador de Pest / Playwright** — las librerías del sistema ya
están instaladas, así que instalar el navegador que espera la versión de
Playwright de tu proyecto no necesita root ni apt:

```bash
npx playwright install chromium
./vendor/bin/pest
```

O reutiliza el Chromium incluido (`CHROME_BIN=/usr/bin/chromium`) con el
`executablePath` de Playwright.

### Caché

La imagen no cambia las rutas de tu proyecto; guarda en caché lo que tu CI permita:

| Qué | Ruta |
| --- | --- |
| Descargas de Composer | `$COMPOSER_HOME/cache` (`/composer/cache`), o `vendor/` con llave en `composer.lock` |
| npm | `~/.npm`, o `node_modules/` con llave en `package-lock.json` |
| Store de pnpm | define `pnpm_config_store_dir=.cache/pnpm` (pnpm 11+ ignora `npm_config_*`) y guarda `.cache/pnpm` |
| Navegadores de Playwright | `~/.cache/ms-playwright` |

### Deploy por SSH

`openssh-client`, `rsync` y Composer vienen incluidos, así que herramientas como
[Laravel Envoy](https://laravel.com/docs/envoy) o [Deployer](https://deployer.org)
corren tal cual:

```bash
eval "$(ssh-agent -s)" && echo "$SSH_PRIVATE_KEY" | ssh-add -
composer global require laravel/envoy && envoy run deploy
```

## Configuración en tiempo de ejecución (variables de entorno)

Defínelas en el job; no hace falta reconstruir. Las de PHP las lee
`/usr/local/etc/php/conf.d/zz-ci.ini` (PHP 8.3+ acepta valores por defecto en los ini).

| Variable | Por defecto | Efecto |
| --- | --- | --- |
| `PHP_MEMORY_LIMIT` | `-1` | `memory_limit` |
| `PHP_OPCACHE_ENABLE_CLI` | `1` | OPcache para scripts de CLI (pruebas, artisan) |
| `PHP_PCOV_ENABLED` | `1` | Driver de cobertura PCOV |
| `PHP_DISPLAY_ERRORS` | `stderr` | `display_errors` |
| `PHP_UPLOAD_MAX_FILESIZE` | `100M` | `upload_max_filesize` |
| `PHP_POST_MAX_SIZE` | `100M` | `post_max_size` |
| `TZ` | `UTC` | Zona horaria del sistema y `date.timezone` |
| `COMPOSER_HOME` | `/composer` | Home de Composer; los binarios globales en `/composer/vendor/bin` están en el `PATH` |
| `COMPOSER_ALLOW_SUPERUSER` | `1` | Composer corre como root sin advertencias |
| `COREPACK_ENABLE_DOWNLOAD_PROMPT` | `0` | Corepack descarga la versión fijada de pnpm/yarn sin preguntar |
| `CHROME_BIN` (browser) | `/usr/bin/chromium` | Ruta de Chromium para Dusk, Puppeteer y Playwright |
| `CHROMEDRIVER_BIN` (browser) | `/usr/bin/chromedriver` | Ruta de ChromeDriver |

## Construye tu propia variante (build args)

```bash
git clone https://github.com/happones/laravel-ci-image.git && cd laravel-ci-image

docker buildx build --target base \
  --build-arg PHP_VERSION=8.4 \
  --build-arg EXTRA_PHP_EXTENSIONS="imagick xdebug soap" \
  --build-arg EXTRA_APT_PACKAGES="ghostscript poppler-utils" \
  -t my/laravel-ci:8.4 .
```

| Argumento | Por defecto | Descripción |
| --- | --- | --- |
| `PHP_VERSION` | `8.4` | Versión de PHP de la imagen oficial `php:<versión>-cli` (`8.3`, `8.4`, `8.5`, o un parche como `8.4.15`) |
| `NODE_VERSION` | `24` | Versión mayor (o exacta) de Node.js, copiada de la imagen oficial `node` |
| `DEBIAN_RELEASE` | `trixie` | Release de Debian de ambas imágenes base (`trixie`, `bookworm`) |
| `COMPOSER_VERSION` | `2` | Tag de la imagen oficial `composer` (`2`, `2.8`, `latest`) |
| `PHP_EXTENSION_INSTALLER_VERSION` | `2` | Tag de [`mlocati/php-extension-installer`](https://github.com/mlocati/docker-php-extension-installer) |
| `PHP_EXTENSIONS` | `bcmath exif gd gmp intl opcache pcntl pcov pdo_mysql pdo_pgsql pgsql redis sockets zip` | Extensiones instaladas; reemplaza la lista para adelgazar la imagen |
| `EXTRA_PHP_EXTENSIONS` | _(vacío)_ | Extensiones que se suman a la lista, con cualquier [sintaxis del instalador](https://github.com/mlocati/docker-php-extension-installer#supported-php-extensions) (`imagick`, `xdebug`, `swoole`, `mongodb-1.20.0`…) |
| `EXTRA_APT_PACKAGES` | _(vacío)_ | Paquetes de Debian que se agregan a la imagen |
| `PNPM_VERSION` | _(vacío)_ | Preinstala una versión de pnpm de forma global (`10`, `10.18.0`); si no, Corepack usa la de `package.json` |
| `PLAYWRIGHT_VERSION` (browser) | `1` | Versión de Playwright cuyas librerías de sistema se instalan |

Targets: `base` y `browser`. Cada combinación también se construye con
`docker buildx bake` (ver [`docker-bake.hcl`](docker-bake.hcl)) o con `make`
(ver [CONTRIBUTING](CONTRIBUTING.md)).

## Verifica la imagen

Cada imagen publicada se firma sin llaves con [Sigstore](https://www.sigstore.dev)
desde el workflow de este repositorio:

```bash
cosign verify happones/laravel-ci-image:8.4 \
  --certificate-identity-regexp '^https://github.com/happones/laravel-ci-image/\.github/workflows/build\.yml@refs/(heads/main|tags/v.+)$' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

Su lista de materiales de software (SBOM, SPDX) y la procedencia del build
(SLSA) van adjuntas:

```bash
docker buildx imagetools inspect happones/laravel-ci-image:8.4 --format '{{ json .SBOM }}'
docker buildx imagetools inspect happones/laravel-ci-image:8.4 --format '{{ json .Provenance }}'
```

## Cómo se construye y se publica

```mermaid
flowchart LR
  A[push / pull request] --> L[Lint<br/>hadolint · docker build --check<br/>shellcheck · actionlint]
  L --> B[Build 3 PHP × 2 variantes<br/>en runners amd64 y arm64]
  B --> T[Smoke test<br/>+ app Laravel en SQLite, MySQL, PostgreSQL]
  T --> S[Escaneo de vulnerabilidades]
  S -->|tag v*, semanal, manual| P[Push por digest<br/>SBOM + procedencia]
  P --> M[Manifiestos multi-arch<br/>y tags]
  M --> C[Firma con Cosign]
  C -->|tag v*| R[Release en GitHub<br/>descripción en Docker Hub]
```

- **Pull requests y pushes** construyen y prueban todas las imágenes; no se publica nada.
- **Un tag de versión** (`v1.2.0`) publica los tags de release y mueve los móviles.
- **Cada lunes** los tags móviles se reconstruyen con las últimas imágenes base.
- Las GitHub Actions están fijadas por SHA de commit y Dependabot las mantiene al día.

Publicar requiere dos secrets del repositorio, `DOCKERHUB_USERNAME` y
`DOCKERHUB_TOKEN` (un access token de Docker Hub con permisos de lectura,
escritura y borrado), y opcionalmente la variable `DOCKERHUB_IMAGE` (por defecto
`happones/laravel-ci-image`).

## Contribuir

Las contribuciones son bienvenidas. Lee la [guía para contribuir](CONTRIBUTING.md)
y el [Código de Conducta](CODE_OF_CONDUCT.md). También son bienvenidas las
traducciones de este README: ver
[agregar una traducción](CONTRIBUTING.md#adding-a-translation-of-the-readme).

## Seguridad

Consulta la [política de seguridad](SECURITY.md). Reporta vulnerabilidades en
privado con
[GitHub Security Advisories](https://github.com/happones/laravel-ci-image/security/advisories/new).

## Licencia

[MIT](LICENSE) © happones
