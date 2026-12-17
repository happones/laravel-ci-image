<div align="center">

# laravel-ci

**Une image Docker rapide, testée et signée pour exécuter des pipelines Laravel et PHP sur n'importe quelle CI/CD.**

PHP 8.3 · 8.4 · 8.5 — Composer — Node.js 24 (npm, pnpm, yarn) — clients MySQL, PostgreSQL et SQLite — Chromium pour Dusk et Playwright

[English](README.md) · [Español](README.es.md) · [简体中文](README.zh-CN.md) · [Português (Brasil)](README.pt-BR.md) · [Deutsch](README.de.md) · [日本語](README.ja.md) · **Français**

[![Build](https://github.com/happones/laravel-ci-image/actions/workflows/build.yml/badge.svg)](https://github.com/happones/laravel-ci-image/actions/workflows/build.yml)
[![Release](https://img.shields.io/github/v/release/happones/laravel-ci-image?sort=semver)](https://github.com/happones/laravel-ci-image/releases)
[![Docker Pulls](https://img.shields.io/docker/pulls/happones/laravel-ci-image?logo=docker&logoColor=white)](https://hub.docker.com/r/happones/laravel-ci-image)
[![Image size](https://img.shields.io/docker/image-size/happones/laravel-ci-image/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/happones/laravel-ci-image/tags)
<br>
[![PHP](https://img.shields.io/badge/PHP-8.3%20%7C%208.4%20%7C%208.5-777BB4?logo=php&logoColor=white)](#tags)
[![Node.js](https://img.shields.io/badge/Node.js-24%20LTS-5FA04E?logo=nodedotjs&logoColor=white)](#ce-qui-est-inclus)
[![Platforms](https://img.shields.io/badge/platforms-amd64%20%7C%20arm64-2496ED?logo=docker&logoColor=white)](#tags)
[![Signed with Sigstore](https://img.shields.io/badge/signed-Sigstore-7B3FE4?logo=sigstore&logoColor=white)](#vérifier-limage)
[![License: MIT](https://img.shields.io/github/license/happones/laravel-ci-image)](LICENSE)
[![Contributor Covenant](https://img.shields.io/badge/Contributor%20Covenant-2.1-4baaaa.svg)](CODE_OF_CONDUCT.md)

</div>

---

## Sommaire

- [Pourquoi](#pourquoi)
- [Démarrage rapide](#démarrage-rapide)
- [Tags](#tags)
- [Ce qui est inclus](#ce-qui-est-inclus)
- [L'utiliser dans votre CI/CD](#lutiliser-dans-votre-cicd)
- [Recettes](#recettes)
- [Configuration à l'exécution](#configuration-à-lexécution)
- [Construire votre propre variante](#construire-votre-propre-variante)
- [Vérifier l'image](#vérifier-limage)
- [Construction et publication](#construction-et-publication)
- [Contribuer](#contribuer) · [Sécurité](#sécurité) · [Licence](#licence)

## Pourquoi

La plupart des pipelines Laravel commencent par installer les extensions PHP, Node.js et les
clients de base de données à chaque exécution. Rien que la compilation de `gd`, `intl` ou `redis`
prend plusieurs minutes sur un runner partagé, et cela recommence dans chaque job.

`laravel-ci` fournit tout cela prêt à l'emploi :

- **Rapide** — rien à installer dans vos jobs : extensions, Composer, Node.js et clients sont
  déjà là.
- **Complète** — tout ce dont une application Laravel a besoin pour le lint, la vérification des
  types, les tests (sur SQLite, MySQL ou PostgreSQL), la compilation des assets, les tests
  navigateur et le déploiement.
- **Testée** — chaque image est validée avec une nouvelle application Laravel sur SQLite,
  MySQL 8.4 et PostgreSQL 17 avant d'être publiée.
- **À jour** — reconstruite chaque semaine à partir des dernières images officielles `php` et
  `node` et des correctifs de sécurité Debian.
- **Fiable** — multi-architecture (amd64 et arm64, compilées nativement), signée avec Sigstore,
  avec un SBOM et la provenance du build.
- **Portable** — une image Docker standard : GitHub Actions, GitLab, Bitbucket, CircleCI, Azure,
  Jenkins, Woodpecker, Drone ou votre ordinateur.

## Démarrage rapide

```bash
docker run --rm -it -v "$PWD:/app" -w /app happones/laravel-ci-image:8.4 bash
```

```bash
composer install && php artisan test
npm ci && npm run build
```

## Tags

Les images sont publiées sur Docker Hub sous
[`happones/laravel-ci-image`](https://hub.docker.com/r/happones/laravel-ci-image), pour
`linux/amd64` et `linux/arm64`.

| Tag | PHP | Variante | Type |
| --- | --- | --- | --- |
| `8.5`, `latest` | 8.5 | base | glissant |
| `8.4` | 8.4 | base | glissant |
| `8.3` | 8.3 | base | glissant |
| `8.5-browser`, `browser` | 8.5 | browser | glissant |
| `8.4-browser` | 8.4 | browser | glissant |
| `8.3-browser` | 8.3 | browser | glissant |
| `8.4-1.0.0`, `8.4-1.0` | 8.4 | base | release |
| `8.4-browser-1.0.0`, `8.4-browser-1.0` | 8.4 | browser | release |

- **Les tags glissants** (`8.4`, `8.4-browser`, `latest`) suivent chaque release et la
  reconstruction hebdomadaire : ils contiennent toujours le dernier correctif de PHP et les mises à
  jour de sécurité. Utilisez-les pour rester à jour.
- **Les tags de release** (`8.4-1.0.0`) ne bougent jamais. Utilisez-les, ou épinglez le digest
  (`happones/laravel-ci-image:8.4@sha256:…`), pour des builds reproductibles.
- **Variantes** : `base` couvre presque tous les pipelines ; `browser` ajoute Chromium pour
  Laravel Dusk, les tests navigateur de Pest et Playwright (environ 0,8 Go de plus, non compressé).

## Ce qui est inclus

| | `base` | `browser` |
| --- | :---: | :---: |
| Debian 13 (trixie) | ✅ | ✅ |
| PHP 8.3 / 8.4 / 8.5 (image officielle `php:*-cli`) | ✅ | ✅ |
| Composer 2 | ✅ | ✅ |
| Node.js 24 LTS, npm, npx | ✅ | ✅ |
| Corepack avec `pnpm` et `yarn` | ✅ | ✅ |
| Client MySQL/MariaDB (`mysql`, `mysqldump`) | ✅ | ✅ |
| Client PostgreSQL 17 (`psql`, `pg_dump`) | ✅ | ✅ |
| SQLite 3 | ✅ | ✅ |
| git, curl, jq, rsync, openssh-client, zip, unzip, xz, gnupg, librsvg2-bin (`rsvg-convert`) | ✅ | ✅ |
| Chromium et ChromeDriver (même version) | | ✅ |
| Bibliothèques système de Playwright, polices (Liberation, Noto emoji), Xvfb | | ✅ |

**Extensions PHP** : `bcmath`, `ctype`, `curl`, `dom`, `exif`, `fileinfo`, `filter`, `gd`, `gmp`,
`iconv`, `intl`, `mbstring`, `opcache`, `openssl`, `pcntl`, `pcov`, `pdo_mysql`, `pdo_pgsql`,
`pdo_sqlite`, `pgsql`, `redis`, `session`, `sockets`, `sodium`, `sqlite3`, `tokenizer`, `xml`,
`zip`, `zlib`. Besoin d'une autre ? Utilisez `EXTRA_PHP_EXTENSIONS` (voir les
[arguments de build](#construire-votre-propre-variante)).

**Les réglages PHP** sont adaptés à la CI : pas de limite de mémoire ni de temps, OPcache en CLI,
UTC et erreurs sur stderr. Chacun se modifie par job avec une
[variable d'environnement](#configuration-à-lexécution).

## L'utiliser dans votre CI/CD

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

## Recettes

### Tests en parallèle

`php artisan test --parallel` crée une base par processus (`testing_test_1`, `testing_test_2`, …) :
l'utilisateur de la base doit donc pouvoir créer des bases. Avec l'image officielle de MySQL,
connectez-vous en `root` ou accordez `testing%` à votre utilisateur. Ajustez `--processes` aux CPU
de votre runner :

```bash
php artisan test --parallel --processes="$(nproc)"
```

### Schema dump

Charger le résultat de
[`php artisan schema:dump`](https://laravel.com/docs/migrations#squashing-migrations) au lieu
d'exécuter des centaines de migrations accélère fortement le premier test de chaque processus.
Laravel charge le dump avec les clients `mysql` / `psql`, inclus dans l'image et compatibles avec
MySQL 8.x, MariaDB et PostgreSQL. Les données insérées par les migrations ne sont pas dans le
dump : réécrivez-les sur l'événement `Illuminate\Database\Events\SchemaLoaded`.

### Couverture de code

PCOV est chargé et activé :

```bash
php artisan test --coverage --min=80
```

Désactivez-le là où vous n'en avez pas besoin (un peu plus rapide) : `PHP_PCOV_ENABLED=0`.

### Tests navigateur

Utilisez un tag `-browser`.

**Laravel Dusk** — utilisez le ChromeDriver inclus (il correspond au Chromium inclus et existe
aussi pour arm64, où Dusk ne peut pas en télécharger) :

```bash
chromedriver --port=9515 &
php artisan serve --host=127.0.0.1 --port=8000 &
DUSK_DRIVER_URL=http://127.0.0.1:9515 APP_URL=http://127.0.0.1:8000 php artisan dusk
```

Dans `tests/DuskTestCase.php`, ignorez `startChromeDriver()` quand `DUSK_DRIVER_URL` est défini, et
ajoutez `--headless=new`, `--no-sandbox` et `--disable-dev-shm-usage` aux options de Chrome (les
conteneurs tournent en root et ont un petit `/dev/shm`).

**Tests navigateur de Pest / Playwright** — les bibliothèques système sont installées : installer
le navigateur attendu par la version de Playwright de votre projet ne demande ni root ni apt :

```bash
npx playwright install chromium
./vendor/bin/pest
```

Ou réutilisez le Chromium inclus (`CHROME_BIN=/usr/bin/chromium`) via l'`executablePath` de
Playwright.

### Cache

L'image ne modifie pas les chemins de votre projet ; mettez en cache ce que votre CI permet :

| Quoi | Chemin |
| --- | --- |
| Téléchargements de Composer | `$COMPOSER_HOME/cache` (`/composer/cache`), ou `vendor/` avec `composer.lock` comme clé |
| npm | `~/.npm`, ou `node_modules/` avec `package-lock.json` comme clé |
| Store de pnpm | définissez `pnpm_config_store_dir=.cache/pnpm` (pnpm 11+ ignore `npm_config_*`) et mettez `.cache/pnpm` en cache |
| Navigateurs de Playwright | `~/.cache/ms-playwright` |

### Déploiement via SSH

`openssh-client`, `rsync` et Composer sont inclus : des outils comme
[Laravel Envoy](https://laravel.com/docs/envoy) ou [Deployer](https://deployer.org) fonctionnent
tels quels :

```bash
eval "$(ssh-agent -s)" && echo "$SSH_PRIVATE_KEY" | ssh-add -
composer global require laravel/envoy && envoy run deploy
```

## Configuration à l'exécution

Définissez ces variables d'environnement dans le job ; aucune reconstruction n'est nécessaire.
Celles de PHP sont lues par `/usr/local/etc/php/conf.d/zz-ci.ini` (PHP 8.3+ accepte des valeurs par
défaut dans les fichiers ini).

| Variable | Défaut | Effet |
| --- | --- | --- |
| `PHP_MEMORY_LIMIT` | `-1` | `memory_limit` |
| `PHP_OPCACHE_ENABLE_CLI` | `1` | OPcache pour les scripts CLI (tests, artisan) |
| `PHP_PCOV_ENABLED` | `1` | Pilote de couverture PCOV |
| `PHP_DISPLAY_ERRORS` | `stderr` | `display_errors` |
| `PHP_UPLOAD_MAX_FILESIZE` | `100M` | `upload_max_filesize` |
| `PHP_POST_MAX_SIZE` | `100M` | `post_max_size` |
| `TZ` | `UTC` | Fuseau horaire du système et `date.timezone` |
| `COMPOSER_HOME` | `/composer` | Répertoire de Composer ; les binaires globaux de `/composer/vendor/bin` sont dans le `PATH` |
| `COMPOSER_ALLOW_SUPERUSER` | `1` | Composer s'exécute en root sans avertissement |
| `COREPACK_ENABLE_DOWNLOAD_PROMPT` | `0` | Corepack télécharge la version épinglée de pnpm/yarn sans demander |
| `CHROME_BIN` (browser) | `/usr/bin/chromium` | Chemin de Chromium pour Dusk, Puppeteer et Playwright |
| `CHROMEDRIVER_BIN` (browser) | `/usr/bin/chromedriver` | Chemin de ChromeDriver |

## Construire votre propre variante

```bash
git clone https://github.com/happones/laravel-ci-image.git && cd laravel-ci-image

docker buildx build --target base \
  --build-arg PHP_VERSION=8.4 \
  --build-arg EXTRA_PHP_EXTENSIONS="imagick xdebug soap" \
  --build-arg EXTRA_APT_PACKAGES="ghostscript poppler-utils" \
  -t my/laravel-ci:8.4 .
```

| Argument | Défaut | Description |
| --- | --- | --- |
| `PHP_VERSION` | `8.4` | Version de PHP de l'image officielle `php:<version>-cli` (`8.3`, `8.4`, `8.5` ou un correctif comme `8.4.15`) |
| `NODE_VERSION` | `24` | Version majeure (ou exacte) de Node.js, copiée de l'image officielle `node` |
| `DEBIAN_RELEASE` | `trixie` | Version de Debian des deux images de base (`trixie`, `bookworm`) |
| `COMPOSER_VERSION` | `2` | Tag de l'image officielle `composer` (`2`, `2.8`, `latest`) |
| `PHP_EXTENSION_INSTALLER_VERSION` | `2` | Tag de [`mlocati/php-extension-installer`](https://github.com/mlocati/docker-php-extension-installer) |
| `PHP_EXTENSIONS` | `bcmath exif gd gmp intl opcache pcntl pcov pdo_mysql pdo_pgsql pgsql redis sockets zip` | Extensions installées ; remplacez la liste pour alléger l'image |
| `EXTRA_PHP_EXTENSIONS` | _(vide)_ | Extensions ajoutées à la liste, avec toute [syntaxe de l'installeur](https://github.com/mlocati/docker-php-extension-installer#supported-php-extensions) (`imagick`, `xdebug`, `swoole`, `mongodb-1.20.0`…) |
| `EXTRA_APT_PACKAGES` | _(vide)_ | Paquets Debian ajoutés à l'image |
| `PNPM_VERSION` | _(vide)_ | Préinstalle une version de pnpm globalement (`10`, `10.18.0`) ; sinon Corepack utilise celle de `package.json` |
| `PLAYWRIGHT_VERSION` (browser) | `1` | Version de Playwright dont les bibliothèques système sont installées |

Cibles : `base` et `browser`. Toutes les combinaisons se construisent aussi avec
`docker buildx bake` (voir [`docker-bake.hcl`](docker-bake.hcl)) ou `make`
(voir [CONTRIBUTING](CONTRIBUTING.md)).

## Vérifier l'image

Chaque image publiée est signée sans clé avec [Sigstore](https://www.sigstore.dev) depuis le
workflow de ce dépôt :

```bash
cosign verify happones/laravel-ci-image:8.4 \
  --certificate-identity-regexp '^https://github.com/happones/laravel-ci-image/\.github/workflows/build\.yml@refs/(heads/main|tags/v.+)$' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

La nomenclature logicielle (SBOM, SPDX) et la provenance du build (SLSA) sont jointes :

```bash
docker buildx imagetools inspect happones/laravel-ci-image:8.4 --format '{{ json .SBOM }}'
docker buildx imagetools inspect happones/laravel-ci-image:8.4 --format '{{ json .Provenance }}'
```

## Construction et publication

```mermaid
flowchart LR
  A[push / pull request] --> L[Lint<br/>hadolint · docker build --check<br/>shellcheck · actionlint]
  L --> B[Build de 3 PHP × 2 variantes<br/>sur des runners amd64 et arm64]
  B --> T[Smoke test<br/>+ app Laravel sur SQLite, MySQL, PostgreSQL]
  T --> S[Analyse de vulnérabilités]
  S -->|tag v*, hebdomadaire, manuel| P[Push par digest<br/>SBOM + provenance]
  P --> M[Manifestes multi-arch<br/>et tags]
  M --> C[Signature Cosign]
  C -->|tag v*| R[Release GitHub<br/>description Docker Hub]
```

- **Les pull requests et les pushes** construisent et testent toutes les images ; rien n'est publié.
- **Un tag de version** (`v1.2.0`) publie les tags de release et déplace les tags glissants.
- **Chaque lundi**, les tags glissants sont reconstruits avec les dernières images de base.
- Les GitHub Actions sont épinglées par SHA de commit et tenues à jour par Dependabot.

La publication nécessite deux secrets du dépôt, `DOCKERHUB_USERNAME` et `DOCKERHUB_TOKEN` (un
jeton d'accès Docker Hub avec les droits de lecture, d'écriture et de suppression), et
optionnellement la variable `DOCKERHUB_IMAGE` (par défaut `happones/laravel-ci-image`).

## Contribuer

Les contributions sont les bienvenues. Lisez le [guide de contribution](CONTRIBUTING.md) et le
[Code de conduite](CODE_OF_CONDUCT.md). Les traductions de ce README sont aussi les bienvenues :
voir [ajouter une traduction](CONTRIBUTING.md#adding-a-translation-of-the-readme).

## Sécurité

Voir la [politique de sécurité](SECURITY.md). Signalez les vulnérabilités en privé via
[GitHub Security Advisories](https://github.com/happones/laravel-ci-image/security/advisories/new).

## Licence

[MIT](LICENSE) © happones
