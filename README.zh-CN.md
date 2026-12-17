<div align="center">

# laravel-ci

**一个快速、经过测试并签名的 Docker 镜像，可在任何 CI/CD 上运行 Laravel 和 PHP 流水线。**

PHP 8.3 · 8.4 · 8.5 — Composer — Node.js 24（npm、pnpm、yarn）— MySQL、PostgreSQL 和 SQLite 客户端 — 用于 Dusk 和 Playwright 的 Chromium

[English](README.md) · [Español](README.es.md) · **简体中文** · [Português (Brasil)](README.pt-BR.md) · [Deutsch](README.de.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[![Build](https://github.com/happones/laravel-ci-image/actions/workflows/build.yml/badge.svg)](https://github.com/happones/laravel-ci-image/actions/workflows/build.yml)
[![Release](https://img.shields.io/github/v/release/happones/laravel-ci-image?sort=semver)](https://github.com/happones/laravel-ci-image/releases)
[![Docker Pulls](https://img.shields.io/docker/pulls/happones/laravel-ci-image?logo=docker&logoColor=white)](https://hub.docker.com/r/happones/laravel-ci-image)
[![Image size](https://img.shields.io/docker/image-size/happones/laravel-ci-image/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/happones/laravel-ci-image/tags)
<br>
[![PHP](https://img.shields.io/badge/PHP-8.3%20%7C%208.4%20%7C%208.5-777BB4?logo=php&logoColor=white)](#标签)
[![Node.js](https://img.shields.io/badge/Node.js-24%20LTS-5FA04E?logo=nodedotjs&logoColor=white)](#包含内容)
[![Platforms](https://img.shields.io/badge/platforms-amd64%20%7C%20arm64-2496ED?logo=docker&logoColor=white)](#标签)
[![Signed with Sigstore](https://img.shields.io/badge/signed-Sigstore-7B3FE4?logo=sigstore&logoColor=white)](#验证镜像)
[![License: MIT](https://img.shields.io/github/license/happones/laravel-ci-image)](LICENSE)
[![Contributor Covenant](https://img.shields.io/badge/Contributor%20Covenant-2.1-4baaaa.svg)](CODE_OF_CONDUCT.md)

</div>

---

## 目录

- [为什么选择它](#为什么选择它)
- [快速开始](#快速开始)
- [标签](#标签)
- [包含内容](#包含内容)
- [在你的 CI/CD 中使用](#在你的-cicd-中使用)
- [实用配方](#实用配方)
- [运行时配置](#运行时配置)
- [构建你自己的变体](#构建你自己的变体)
- [验证镜像](#验证镜像)
- [构建与发布流程](#构建与发布流程)
- [贡献](#贡献) · [安全](#安全) · [许可证](#许可证)

## 为什么选择它

大多数 Laravel 流水线每次运行都要先安装 PHP 扩展、Node.js 和数据库客户端。在共享 runner
上，仅编译 `gd`、`intl` 或 `redis` 就要花上几分钟，而且每个 job 都要重来一遍。

`laravel-ci` 把这一切都预先准备好了：

- **快速** — job 中无需安装任何东西：扩展、Composer、Node.js 和客户端都已就绪。
- **完整** — Laravel 应用进行 lint、类型检查、测试（SQLite、MySQL 或 PostgreSQL）、构建前端资源、
  浏览器测试和部署所需的一切。
- **经过测试** — 每个镜像在发布前都会用一个全新的 Laravel 应用在 SQLite、MySQL 8.4 和
  PostgreSQL 17 上进行验证。
- **保持最新** — 每周基于最新的官方 `php`、`node` 镜像和 Debian 安全补丁重新构建。
- **值得信赖** — 多架构（amd64 和 arm64，原生构建），使用 Sigstore 签名，并附带 SBOM 和构建来源证明。
- **可移植** — 一个普通的 Docker 镜像：GitHub Actions、GitLab、Bitbucket、CircleCI、Azure、
  Jenkins、Woodpecker、Drone，或者你的笔记本电脑。

## 快速开始

```bash
docker run --rm -it -v "$PWD:/app" -w /app happones/laravel-ci-image:8.4 bash
```

```bash
composer install && php artisan test
npm ci && npm run build
```

## 标签

镜像以 [`happones/laravel-ci-image`](https://hub.docker.com/r/happones/laravel-ci-image)
发布在 Docker Hub 上，支持 `linux/amd64` 和 `linux/arm64`。

| 标签 | PHP | 变体 | 类型 |
| --- | --- | --- | --- |
| `8.5`, `latest` | 8.5 | base | 滚动 |
| `8.4` | 8.4 | base | 滚动 |
| `8.3` | 8.3 | base | 滚动 |
| `8.5-browser`, `browser` | 8.5 | browser | 滚动 |
| `8.4-browser` | 8.4 | browser | 滚动 |
| `8.3-browser` | 8.3 | browser | 滚动 |
| `8.4-1.0.0`, `8.4-1.0` | 8.4 | base | 发布版 |
| `8.4-browser-1.0.0`, `8.4-browser-1.0` | 8.4 | browser | 发布版 |

- **滚动标签**（`8.4`、`8.4-browser`、`latest`）会随每次发布和每周重建而更新，因此始终包含最新的
  PHP 补丁版本和安全修复。想保持最新时使用它们。
- **发布版标签**（`8.4-1.0.0`）永不变动。需要可复现的构建时，使用它们或固定摘要
  （`happones/laravel-ci-image:8.4@sha256:…`）。
- **变体**：`base` 几乎覆盖所有流水线；`browser` 额外加入 Chromium，用于 Laravel Dusk、Pest
  浏览器测试和 Playwright（未压缩约多 0.8 GB）。

## 包含内容

| | `base` | `browser` |
| --- | :---: | :---: |
| Debian 13 (trixie) | ✅ | ✅ |
| PHP 8.3 / 8.4 / 8.5（官方 `php:*-cli` 镜像） | ✅ | ✅ |
| Composer 2 | ✅ | ✅ |
| Node.js 24 LTS、npm、npx | ✅ | ✅ |
| Corepack 以及 `pnpm` 和 `yarn` | ✅ | ✅ |
| MySQL/MariaDB 客户端（`mysql`、`mysqldump`） | ✅ | ✅ |
| PostgreSQL 17 客户端（`psql`、`pg_dump`） | ✅ | ✅ |
| SQLite 3 | ✅ | ✅ |
| git、curl、jq、rsync、openssh-client、zip、unzip、xz、gnupg、librsvg2-bin（`rsvg-convert`） | ✅ | ✅ |
| Chromium 和 ChromeDriver（同一版本） | | ✅ |
| Playwright 系统库、字体（Liberation、Noto emoji）、Xvfb | | ✅ |

**PHP 扩展**：`bcmath`、`ctype`、`curl`、`dom`、`exif`、`fileinfo`、`filter`、`gd`、`gmp`、
`iconv`、`intl`、`mbstring`、`opcache`、`openssl`、`pcntl`、`pcov`、`pdo_mysql`、`pdo_pgsql`、
`pdo_sqlite`、`pgsql`、`redis`、`session`、`sockets`、`sodium`、`sqlite3`、`tokenizer`、`xml`、
`zip`、`zlib`。需要其他扩展？使用 `EXTRA_PHP_EXTENSIONS`（见[构建参数](#构建你自己的变体)）。

**PHP 设置**针对 CI 调整：不限制内存和执行时间、CLI 启用 OPcache、UTC 时区、错误输出到 stderr。
每一项都可以通过[环境变量](#运行时配置)按 job 修改。

## 在你的 CI/CD 中使用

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

## 实用配方

### 并行测试

`php artisan test --parallel` 会为每个进程创建一个数据库（`testing_test_1`、`testing_test_2`……），
因此数据库用户需要有创建数据库的权限。使用官方 MySQL 镜像时，请以 `root` 连接，或者把
`testing%` 授权给你的用户。让 `--processes` 与 runner 的 CPU 数量一致：

```bash
php artisan test --parallel --processes="$(nproc)"
```

### Schema dump

加载 [`php artisan schema:dump`](https://laravel.com/docs/migrations#squashing-migrations) 的结果，
而不是运行几百个迁移，可以让每个进程的第一个测试快很多。Laravel 使用 `mysql` / `psql` 客户端加载
dump，它们已包含在镜像中，适用于 MySQL 8.x、MariaDB 和 PostgreSQL。迁移插入的数据不在 dump 中：
请在 `Illuminate\Database\Events\SchemaLoaded` 事件中重新写入。

### 代码覆盖率

PCOV 已加载并启用：

```bash
php artisan test --coverage --min=80
```

不需要时可以关闭（稍快一些）：`PHP_PCOV_ENABLED=0`。

### 浏览器测试

使用带 `-browser` 的标签。

**Laravel Dusk** — 使用镜像自带的 ChromeDriver（它与自带的 Chromium 版本一致，并且支持 arm64，
而 Dusk 在 arm64 上无法下载驱动）：

```bash
chromedriver --port=9515 &
php artisan serve --host=127.0.0.1 --port=8000 &
DUSK_DRIVER_URL=http://127.0.0.1:9515 APP_URL=http://127.0.0.1:8000 php artisan dusk
```

在 `tests/DuskTestCase.php` 中，当设置了 `DUSK_DRIVER_URL` 时跳过 `startChromeDriver()`，并在
Chrome 选项中加入 `--headless=new`、`--no-sandbox` 和 `--disable-dev-shm-usage`（容器以 root
运行，且 `/dev/shm` 较小）。

**Pest 浏览器测试 / Playwright** — 系统库已安装，因此安装项目 Playwright 版本所需的浏览器
不需要 root 或 apt：

```bash
npx playwright install chromium
./vendor/bin/pest
```

也可以通过 Playwright 的 `executablePath` 复用自带的 Chromium（`CHROME_BIN=/usr/bin/chromium`）。

### 缓存

镜像不会改变你的项目路径；按你的 CI 支持的方式缓存：

| 内容 | 路径 |
| --- | --- |
| Composer 下载 | `$COMPOSER_HOME/cache`（`/composer/cache`），或以 `composer.lock` 为键缓存 `vendor/` |
| npm | `~/.npm`，或以 `package-lock.json` 为键缓存 `node_modules/` |
| pnpm store | 设置 `pnpm_config_store_dir=.cache/pnpm`（pnpm 11+ 忽略 `npm_config_*`）并缓存 `.cache/pnpm` |
| Playwright 浏览器 | `~/.cache/ms-playwright` |

### 通过 SSH 部署

镜像包含 `openssh-client`、`rsync` 和 Composer，因此 [Laravel Envoy](https://laravel.com/docs/envoy)
或 [Deployer](https://deployer.org) 等工具可以直接运行：

```bash
eval "$(ssh-agent -s)" && echo "$SSH_PRIVATE_KEY" | ssh-add -
composer global require laravel/envoy && envoy run deploy
```

## 运行时配置

在 job 中设置这些环境变量即可，无需重新构建。PHP 相关变量由
`/usr/local/etc/php/conf.d/zz-ci.ini` 读取（PHP 8.3+ 支持在 ini 文件中设置默认值）。

| 变量 | 默认值 | 作用 |
| --- | --- | --- |
| `PHP_MEMORY_LIMIT` | `-1` | `memory_limit` |
| `PHP_OPCACHE_ENABLE_CLI` | `1` | CLI 脚本（测试、artisan）的 OPcache |
| `PHP_PCOV_ENABLED` | `1` | PCOV 代码覆盖率驱动 |
| `PHP_DISPLAY_ERRORS` | `stderr` | `display_errors` |
| `PHP_UPLOAD_MAX_FILESIZE` | `100M` | `upload_max_filesize` |
| `PHP_POST_MAX_SIZE` | `100M` | `post_max_size` |
| `TZ` | `UTC` | 系统时区和 `date.timezone` |
| `COMPOSER_HOME` | `/composer` | Composer 主目录；`/composer/vendor/bin` 中的全局命令已加入 `PATH` |
| `COMPOSER_ALLOW_SUPERUSER` | `1` | Composer 以 root 运行时不发出警告 |
| `COREPACK_ENABLE_DOWNLOAD_PROMPT` | `0` | Corepack 无需确认即可下载固定版本的 pnpm/yarn |
| `CHROME_BIN`（browser） | `/usr/bin/chromium` | 供 Dusk、Puppeteer 和 Playwright 使用的 Chromium 路径 |
| `CHROMEDRIVER_BIN`（browser） | `/usr/bin/chromedriver` | ChromeDriver 路径 |

## 构建你自己的变体

```bash
git clone https://github.com/happones/laravel-ci-image.git && cd laravel-ci-image

docker buildx build --target base \
  --build-arg PHP_VERSION=8.4 \
  --build-arg EXTRA_PHP_EXTENSIONS="imagick xdebug soap" \
  --build-arg EXTRA_APT_PACKAGES="ghostscript poppler-utils" \
  -t my/laravel-ci:8.4 .
```

| 参数 | 默认值 | 说明 |
| --- | --- | --- |
| `PHP_VERSION` | `8.4` | 官方 `php:<版本>-cli` 镜像的 PHP 版本（`8.3`、`8.4`、`8.5`，或补丁版本如 `8.4.15`） |
| `NODE_VERSION` | `24` | Node.js 主版本（或精确版本），复制自官方 `node` 镜像 |
| `DEBIAN_RELEASE` | `trixie` | 两个基础镜像的 Debian 版本（`trixie`、`bookworm`） |
| `COMPOSER_VERSION` | `2` | 官方 `composer` 镜像的标签（`2`、`2.8`、`latest`） |
| `PHP_EXTENSION_INSTALLER_VERSION` | `2` | [`mlocati/php-extension-installer`](https://github.com/mlocati/docker-php-extension-installer) 的标签 |
| `PHP_EXTENSIONS` | `bcmath exif gd gmp intl opcache pcntl pcov pdo_mysql pdo_pgsql pgsql redis sockets zip` | 要安装的扩展；替换此列表可精简镜像 |
| `EXTRA_PHP_EXTENSIONS` | _（空）_ | 追加的扩展，支持[安装器的任意语法](https://github.com/mlocati/docker-php-extension-installer#supported-php-extensions)（`imagick`、`xdebug`、`swoole`、`mongodb-1.20.0`……） |
| `EXTRA_APT_PACKAGES` | _（空）_ | 额外安装的 Debian 软件包 |
| `PNPM_VERSION` | _（空）_ | 全局预装某个 pnpm 版本（`10`、`10.18.0`）；否则 Corepack 使用 `package.json` 中的版本 |
| `PLAYWRIGHT_VERSION`（browser） | `1` | 安装其系统库所对应的 Playwright 版本 |

构建目标：`base` 和 `browser`。也可以用 `docker buildx bake`（见 [`docker-bake.hcl`](docker-bake.hcl)）
或 `make`（见 [CONTRIBUTING](CONTRIBUTING.md)）构建所有组合。

## 验证镜像

每个已发布的镜像都由本仓库的工作流使用 [Sigstore](https://www.sigstore.dev) 进行无密钥签名：

```bash
cosign verify happones/laravel-ci-image:8.4 \
  --certificate-identity-regexp '^https://github.com/happones/laravel-ci-image/\.github/workflows/build\.yml@refs/(heads/main|tags/v.+)$' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

镜像附带软件物料清单（SBOM，SPDX）和构建来源证明（SLSA）：

```bash
docker buildx imagetools inspect happones/laravel-ci-image:8.4 --format '{{ json .SBOM }}'
docker buildx imagetools inspect happones/laravel-ci-image:8.4 --format '{{ json .Provenance }}'
```

## 构建与发布流程

```mermaid
flowchart LR
  A[push / pull request] --> L[Lint<br/>hadolint · docker build --check<br/>shellcheck · actionlint]
  L --> B[构建 3 个 PHP × 2 个变体<br/>在 amd64 和 arm64 runner 上]
  B --> T[冒烟测试<br/>+ Laravel 应用：SQLite、MySQL、PostgreSQL]
  T --> S[漏洞扫描]
  S -->|tag v*、每周、手动| P[按摘要推送<br/>SBOM + 来源证明]
  P --> M[多架构清单<br/>和标签]
  M --> C[Cosign 签名]
  C -->|tag v*| R[GitHub release<br/>Docker Hub 描述]
```

- **Pull request 和 push** 会构建并测试所有镜像，但不发布任何内容。
- **版本标签**（`v1.2.0`）会发布发布版标签并更新滚动标签。
- **每周一**都会基于最新的基础镜像重建滚动标签。
- GitHub Actions 固定到提交 SHA，并由 Dependabot 保持更新。

发布需要两个仓库 secret：`DOCKERHUB_USERNAME` 和 `DOCKERHUB_TOKEN`（具有读、写、删除权限的
Docker Hub 访问令牌），以及可选的变量 `DOCKERHUB_IMAGE`（默认 `happones/laravel-ci-image`）。

## 贡献

欢迎贡献。请阅读[贡献指南](CONTRIBUTING.md)和[行为准则](CODE_OF_CONDUCT.md)。也欢迎翻译本 README：
见[添加翻译](CONTRIBUTING.md#adding-a-translation-of-the-readme)。

## 安全

见[安全策略](SECURITY.md)。请通过
[GitHub Security Advisories](https://github.com/happones/laravel-ci-image/security/advisories/new)
私下报告漏洞。

## 许可证

[MIT](LICENSE) © happones
