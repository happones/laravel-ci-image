<div align="center">

# laravel-ci

**Uma imagem Docker rápida, testada e assinada para rodar pipelines Laravel e PHP em qualquer CI/CD.**

PHP 8.3 · 8.4 · 8.5 — Composer — Node.js 24 (npm, pnpm, yarn) — clientes MySQL, PostgreSQL e SQLite — Chromium para Dusk e Playwright

[English](README.md) · [Español](README.es.md) · [简体中文](README.zh-CN.md) · **Português (Brasil)** · [Deutsch](README.de.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[![Build](https://github.com/happones/laravel-ci-image/actions/workflows/build.yml/badge.svg)](https://github.com/happones/laravel-ci-image/actions/workflows/build.yml)
[![Release](https://img.shields.io/github/v/release/happones/laravel-ci-image?sort=semver)](https://github.com/happones/laravel-ci-image/releases)
[![Docker Pulls](https://img.shields.io/docker/pulls/happones/laravel-ci-image?logo=docker&logoColor=white)](https://hub.docker.com/r/happones/laravel-ci-image)
[![Image size](https://img.shields.io/docker/image-size/happones/laravel-ci-image/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/happones/laravel-ci-image/tags)
<br>
[![PHP](https://img.shields.io/badge/PHP-8.3%20%7C%208.4%20%7C%208.5-777BB4?logo=php&logoColor=white)](#tags)
[![Node.js](https://img.shields.io/badge/Node.js-24%20LTS-5FA04E?logo=nodedotjs&logoColor=white)](#o-que-vem-incluído)
[![Platforms](https://img.shields.io/badge/platforms-amd64%20%7C%20arm64-2496ED?logo=docker&logoColor=white)](#tags)
[![Signed with Sigstore](https://img.shields.io/badge/signed-Sigstore-7B3FE4?logo=sigstore&logoColor=white)](#verifique-a-imagem)
[![License: MIT](https://img.shields.io/github/license/happones/laravel-ci-image)](LICENSE)
[![Contributor Covenant](https://img.shields.io/badge/Contributor%20Covenant-2.1-4baaaa.svg)](CODE_OF_CONDUCT.md)

</div>

---

## Conteúdo

- [Por que usar](#por-que-usar)
- [Início rápido](#início-rápido)
- [Tags](#tags)
- [O que vem incluído](#o-que-vem-incluído)
- [Use no seu CI/CD](#use-no-seu-cicd)
- [Receitas](#receitas)
- [Configuração em tempo de execução](#configuração-em-tempo-de-execução)
- [Monte sua própria variante](#monte-sua-própria-variante)
- [Verifique a imagem](#verifique-a-imagem)
- [Como é construída e publicada](#como-é-construída-e-publicada)
- [Contribuir](#contribuir) · [Segurança](#segurança) · [Licença](#licença)

## Por que usar

A maioria dos pipelines Laravel começa instalando extensões PHP, Node.js e clientes de banco
de dados a cada execução. Só compilar `gd`, `intl` ou `redis` leva minutos em um runner
compartilhado, e isso se repete em cada job.

A `laravel-ci` já traz tudo isso pronto:

- **Rápida** — nada para instalar nos seus jobs: extensões, Composer, Node.js e clientes já
  estão lá.
- **Completa** — tudo o que uma aplicação Laravel precisa para lint, checagem de tipos, testes
  (em SQLite, MySQL ou PostgreSQL), build dos assets, testes de navegador e deploy.
- **Testada** — cada imagem é validada com uma aplicação Laravel nova em SQLite, MySQL 8.4 e
  PostgreSQL 17 antes de ser publicada.
- **Atualizada** — reconstruída toda semana sobre as imagens oficiais mais recentes de `php` e
  `node` e os patches de segurança do Debian.
- **Confiável** — multi-arquitetura (amd64 e arm64, compiladas nativamente), assinada com
  Sigstore, com SBOM e proveniência do build anexados.
- **Portável** — uma imagem Docker comum: GitHub Actions, GitLab, Bitbucket, CircleCI, Azure,
  Jenkins, Woodpecker, Drone ou o seu notebook.

## Início rápido

```bash
docker run --rm -it -v "$PWD:/app" -w /app happones/laravel-ci-image:8.4 bash
```

```bash
composer install && php artisan test
npm ci && npm run build
```

## Tags

As imagens são publicadas no Docker Hub como
[`happones/laravel-ci-image`](https://hub.docker.com/r/happones/laravel-ci-image), para
`linux/amd64` e `linux/arm64`.

| Tag | PHP | Variante | Tipo |
| --- | --- | --- | --- |
| `8.5`, `latest` | 8.5 | base | móvel |
| `8.4` | 8.4 | base | móvel |
| `8.3` | 8.3 | base | móvel |
| `8.5-browser`, `browser` | 8.5 | browser | móvel |
| `8.4-browser` | 8.4 | browser | móvel |
| `8.3-browser` | 8.3 | browser | móvel |
| `8.4-1.0.0`, `8.4-1.0` | 8.4 | base | release |
| `8.4-browser-1.0.0`, `8.4-browser-1.0` | 8.4 | browser | release |

- **Tags móveis** (`8.4`, `8.4-browser`, `latest`) acompanham cada release e a reconstrução
  semanal, então sempre trazem o patch mais recente do PHP e as correções de segurança. Use-as
  para ficar em dia.
- **Tags de release** (`8.4-1.0.0`) nunca mudam. Use-as, ou fixe o digest
  (`happones/laravel-ci-image:8.4@sha256:…`), quando precisar de builds reproduzíveis.
- **Variantes**: `base` atende quase qualquer pipeline; `browser` adiciona o Chromium para
  Laravel Dusk, testes de navegador do Pest e Playwright (cerca de 0,8 GB a mais, sem compressão).

## O que vem incluído

| | `base` | `browser` |
| --- | :---: | :---: |
| Debian 13 (trixie) | ✅ | ✅ |
| PHP 8.3 / 8.4 / 8.5 (imagem oficial `php:*-cli`) | ✅ | ✅ |
| Composer 2 | ✅ | ✅ |
| Node.js 24 LTS, npm, npx | ✅ | ✅ |
| Corepack com `pnpm` e `yarn` | ✅ | ✅ |
| Cliente MySQL/MariaDB (`mysql`, `mysqldump`) | ✅ | ✅ |
| Cliente PostgreSQL 17 (`psql`, `pg_dump`) | ✅ | ✅ |
| SQLite 3 | ✅ | ✅ |
| git, curl, jq, rsync, openssh-client, zip, unzip, xz, gnupg, librsvg2-bin (`rsvg-convert`) | ✅ | ✅ |
| Chromium e ChromeDriver (mesma versão) | | ✅ |
| Bibliotecas de sistema do Playwright, fontes (Liberation, Noto emoji), Xvfb | | ✅ |

**Extensões PHP**: `bcmath`, `ctype`, `curl`, `dom`, `exif`, `fileinfo`, `filter`, `gd`, `gmp`,
`iconv`, `intl`, `mbstring`, `opcache`, `openssl`, `pcntl`, `pcov`, `pdo_mysql`, `pdo_pgsql`,
`pdo_sqlite`, `pgsql`, `redis`, `session`, `sockets`, `sodium`, `sqlite3`, `tokenizer`, `xml`,
`zip`, `zlib`. Precisa de outra? Use `EXTRA_PHP_EXTENSIONS` (veja os
[build args](#monte-sua-própria-variante)).

**Configurações do PHP** pensadas para CI: sem limite de memória nem de tempo, OPcache na CLI,
UTC e erros no stderr. Cada uma pode ser alterada por job com uma
[variável de ambiente](#configuração-em-tempo-de-execução).

## Use no seu CI/CD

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

## Receitas

### Testes em paralelo

`php artisan test --parallel` cria um banco por processo (`testing_test_1`, `testing_test_2`, …),
então o usuário do banco precisa de permissão para criar bancos. Com a imagem oficial do MySQL,
conecte como `root` ou conceda `testing%` ao seu usuário. Ajuste `--processes` às CPUs do runner:

```bash
php artisan test --parallel --processes="$(nproc)"
```

### Schema dump

Carregar o resultado de
[`php artisan schema:dump`](https://laravel.com/docs/migrations#squashing-migrations) em vez de
rodar centenas de migrations deixa o primeiro teste de cada processo muito mais rápido. O Laravel
carrega o dump com os clientes `mysql` / `psql`, que já vêm na imagem e funcionam com MySQL 8.x,
MariaDB e PostgreSQL. Os dados que as migrations inserem não ficam no dump: grave-os de novo no
evento `Illuminate\Database\Events\SchemaLoaded`.

### Cobertura de código

O PCOV vem carregado e ativo:

```bash
php artisan test --coverage --min=80
```

Desligue-o onde não precisar (um pouco mais rápido): `PHP_PCOV_ENABLED=0`.

### Testes de navegador

Use uma tag `-browser`.

**Laravel Dusk** — use o ChromeDriver incluído (ele corresponde ao Chromium incluído e também
existe para arm64, onde o Dusk não consegue baixar um):

```bash
chromedriver --port=9515 &
php artisan serve --host=127.0.0.1 --port=8000 &
DUSK_DRIVER_URL=http://127.0.0.1:9515 APP_URL=http://127.0.0.1:8000 php artisan dusk
```

Em `tests/DuskTestCase.php`, pule `startChromeDriver()` quando `DUSK_DRIVER_URL` estiver
definido e adicione `--headless=new`, `--no-sandbox` e `--disable-dev-shm-usage` às opções do
Chrome (contêineres rodam como root e têm um `/dev/shm` pequeno).

**Testes de navegador do Pest / Playwright** — as bibliotecas de sistema já estão instaladas,
então instalar o navegador que a versão do Playwright do seu projeto espera não exige root nem apt:

```bash
npx playwright install chromium
./vendor/bin/pest
```

Ou reaproveite o Chromium incluído (`CHROME_BIN=/usr/bin/chromium`) pelo `executablePath` do
Playwright.

### Cache

A imagem não muda os caminhos do seu projeto; faça cache do que o seu CI suportar:

| O quê | Caminho |
| --- | --- |
| Downloads do Composer | `$COMPOSER_HOME/cache` (`/composer/cache`), ou `vendor/` com chave em `composer.lock` |
| npm | `~/.npm`, ou `node_modules/` com chave em `package-lock.json` |
| Store do pnpm | defina `pnpm_config_store_dir=.cache/pnpm` (o pnpm 11+ ignora `npm_config_*`) e faça cache de `.cache/pnpm` |
| Navegadores do Playwright | `~/.cache/ms-playwright` |

### Deploy via SSH

`openssh-client`, `rsync` e Composer estão incluídos, então ferramentas como
[Laravel Envoy](https://laravel.com/docs/envoy) ou [Deployer](https://deployer.org) rodam como estão:

```bash
eval "$(ssh-agent -s)" && echo "$SSH_PRIVATE_KEY" | ssh-add -
composer global require laravel/envoy && envoy run deploy
```

## Configuração em tempo de execução

Defina estas variáveis de ambiente no job; não é preciso reconstruir. As do PHP são lidas por
`/usr/local/etc/php/conf.d/zz-ci.ini` (o PHP 8.3+ aceita valores padrão em arquivos ini).

| Variável | Padrão | Efeito |
| --- | --- | --- |
| `PHP_MEMORY_LIMIT` | `-1` | `memory_limit` |
| `PHP_OPCACHE_ENABLE_CLI` | `1` | OPcache para scripts de CLI (testes, artisan) |
| `PHP_PCOV_ENABLED` | `1` | Driver de cobertura PCOV |
| `PHP_DISPLAY_ERRORS` | `stderr` | `display_errors` |
| `PHP_UPLOAD_MAX_FILESIZE` | `100M` | `upload_max_filesize` |
| `PHP_POST_MAX_SIZE` | `100M` | `post_max_size` |
| `TZ` | `UTC` | Fuso horário do sistema e `date.timezone` |
| `COMPOSER_HOME` | `/composer` | Home do Composer; os binários globais em `/composer/vendor/bin` estão no `PATH` |
| `COMPOSER_ALLOW_SUPERUSER` | `1` | O Composer roda como root sem avisos |
| `COREPACK_ENABLE_DOWNLOAD_PROMPT` | `0` | O Corepack baixa a versão fixada do pnpm/yarn sem perguntar |
| `CHROME_BIN` (browser) | `/usr/bin/chromium` | Caminho do Chromium para Dusk, Puppeteer e Playwright |
| `CHROMEDRIVER_BIN` (browser) | `/usr/bin/chromedriver` | Caminho do ChromeDriver |

## Monte sua própria variante

```bash
git clone https://github.com/happones/laravel-ci-image.git && cd laravel-ci-image

docker buildx build --target base \
  --build-arg PHP_VERSION=8.4 \
  --build-arg EXTRA_PHP_EXTENSIONS="imagick xdebug soap" \
  --build-arg EXTRA_APT_PACKAGES="ghostscript poppler-utils" \
  -t my/laravel-ci:8.4 .
```

| Argumento | Padrão | Descrição |
| --- | --- | --- |
| `PHP_VERSION` | `8.4` | Versão do PHP da imagem oficial `php:<versão>-cli` (`8.3`, `8.4`, `8.5` ou um patch como `8.4.15`) |
| `NODE_VERSION` | `24` | Versão principal (ou exata) do Node.js, copiada da imagem oficial `node` |
| `DEBIAN_RELEASE` | `trixie` | Release do Debian das duas imagens base (`trixie`, `bookworm`) |
| `COMPOSER_VERSION` | `2` | Tag da imagem oficial `composer` (`2`, `2.8`, `latest`) |
| `PHP_EXTENSION_INSTALLER_VERSION` | `2` | Tag do [`mlocati/php-extension-installer`](https://github.com/mlocati/docker-php-extension-installer) |
| `PHP_EXTENSIONS` | `bcmath exif gd gmp intl opcache pcntl pcov pdo_mysql pdo_pgsql pgsql redis sockets zip` | Extensões instaladas; substitua a lista para deixar a imagem mais enxuta |
| `EXTRA_PHP_EXTENSIONS` | _(vazio)_ | Extensões somadas à lista, com qualquer [sintaxe do instalador](https://github.com/mlocati/docker-php-extension-installer#supported-php-extensions) (`imagick`, `xdebug`, `swoole`, `mongodb-1.20.0`…) |
| `EXTRA_APT_PACKAGES` | _(vazio)_ | Pacotes do Debian adicionados à imagem |
| `PNPM_VERSION` | _(vazio)_ | Pré-instala uma versão do pnpm globalmente (`10`, `10.18.0`); senão o Corepack usa a do `package.json` |
| `PLAYWRIGHT_VERSION` (browser) | `1` | Versão do Playwright cujas bibliotecas de sistema são instaladas |

Targets: `base` e `browser`. Todas as combinações também podem ser construídas com
`docker buildx bake` (veja [`docker-bake.hcl`](docker-bake.hcl)) ou `make`
(veja [CONTRIBUTING](CONTRIBUTING.md)).

## Verifique a imagem

Cada imagem publicada é assinada sem chave com [Sigstore](https://www.sigstore.dev) a partir do
workflow deste repositório:

```bash
cosign verify happones/laravel-ci-image:8.4 \
  --certificate-identity-regexp '^https://github.com/happones/laravel-ci-image/\.github/workflows/build\.yml@refs/(heads/main|tags/v.+)$' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

A lista de materiais de software (SBOM, SPDX) e a proveniência do build (SLSA) vêm anexadas:

```bash
docker buildx imagetools inspect happones/laravel-ci-image:8.4 --format '{{ json .SBOM }}'
docker buildx imagetools inspect happones/laravel-ci-image:8.4 --format '{{ json .Provenance }}'
```

## Como é construída e publicada

```mermaid
flowchart LR
  A[push / pull request] --> L[Lint<br/>hadolint · docker build --check<br/>shellcheck · actionlint]
  L --> B[Build de 3 PHP × 2 variantes<br/>em runners amd64 e arm64]
  B --> T[Smoke test<br/>+ app Laravel em SQLite, MySQL, PostgreSQL]
  T --> S[Varredura de vulnerabilidades]
  S -->|tag v*, semanal, manual| P[Push por digest<br/>SBOM + proveniência]
  P --> M[Manifestos multi-arch<br/>e tags]
  M --> C[Assinatura com Cosign]
  C -->|tag v*| R[Release no GitHub<br/>descrição no Docker Hub]
```

- **Pull requests e pushes** constroem e testam todas as imagens; nada é publicado.
- **Uma tag de versão** (`v1.2.0`) publica as tags de release e move as móveis.
- **Toda segunda-feira** as tags móveis são reconstruídas com as imagens base mais recentes.
- As GitHub Actions são fixadas por SHA de commit e mantidas em dia pelo Dependabot.

Para publicar são necessários dois secrets do repositório, `DOCKERHUB_USERNAME` e
`DOCKERHUB_TOKEN` (um access token do Docker Hub com permissão de leitura, escrita e exclusão), e
opcionalmente a variável `DOCKERHUB_IMAGE` (padrão `happones/laravel-ci-image`).

## Contribuir

Contribuições são bem-vindas. Leia o [guia de contribuição](CONTRIBUTING.md) e o
[Código de Conduta](CODE_OF_CONDUCT.md). Traduções deste README também são bem-vindas: veja
[como adicionar uma tradução](CONTRIBUTING.md#adding-a-translation-of-the-readme).

## Segurança

Veja a [política de segurança](SECURITY.md). Reporte vulnerabilidades de forma privada pelo
[GitHub Security Advisories](https://github.com/happones/laravel-ci-image/security/advisories/new).

## Licença

[MIT](LICENSE) © happones
