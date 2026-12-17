<div align="center">

# laravel-ci

**あらゆる CI/CD で Laravel と PHP のパイプラインを実行できる、高速でテスト済み・署名付きの Docker イメージ。**

PHP 8.3 · 8.4 · 8.5 — Composer — Node.js 24（npm、pnpm、yarn）— MySQL・PostgreSQL・SQLite クライアント — Dusk と Playwright 用の Chromium

[English](README.md) · [Español](README.es.md) · [简体中文](README.zh-CN.md) · [Português (Brasil)](README.pt-BR.md) · [Deutsch](README.de.md) · **日本語** · [Français](README.fr.md)

[![Build](https://github.com/happones/laravel-ci-image/actions/workflows/build.yml/badge.svg)](https://github.com/happones/laravel-ci-image/actions/workflows/build.yml)
[![Release](https://img.shields.io/github/v/release/happones/laravel-ci-image?sort=semver)](https://github.com/happones/laravel-ci-image/releases)
[![Docker Pulls](https://img.shields.io/docker/pulls/happones/laravel-ci-image?logo=docker&logoColor=white)](https://hub.docker.com/r/happones/laravel-ci-image)
[![Image size](https://img.shields.io/docker/image-size/happones/laravel-ci-image/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/happones/laravel-ci-image/tags)
<br>
[![PHP](https://img.shields.io/badge/PHP-8.3%20%7C%208.4%20%7C%208.5-777BB4?logo=php&logoColor=white)](#タグ)
[![Node.js](https://img.shields.io/badge/Node.js-24%20LTS-5FA04E?logo=nodedotjs&logoColor=white)](#含まれるもの)
[![Platforms](https://img.shields.io/badge/platforms-amd64%20%7C%20arm64-2496ED?logo=docker&logoColor=white)](#タグ)
[![Signed with Sigstore](https://img.shields.io/badge/signed-Sigstore-7B3FE4?logo=sigstore&logoColor=white)](#イメージの検証)
[![License: MIT](https://img.shields.io/github/license/happones/laravel-ci-image)](LICENSE)
[![Contributor Covenant](https://img.shields.io/badge/Contributor%20Covenant-2.1-4baaaa.svg)](CODE_OF_CONDUCT.md)

</div>

---

## 目次

- [なぜ使うのか](#なぜ使うのか)
- [クイックスタート](#クイックスタート)
- [タグ](#タグ)
- [含まれるもの](#含まれるもの)
- [CI/CD での使い方](#cicd-での使い方)
- [レシピ](#レシピ)
- [実行時の設定](#実行時の設定)
- [独自バリアントのビルド](#独自バリアントのビルド)
- [イメージの検証](#イメージの検証)
- [ビルドとリリースの流れ](#ビルドとリリースの流れ)
- [コントリビュート](#コントリビュート) · [セキュリティ](#セキュリティ) · [ライセンス](#ライセンス)

## なぜ使うのか

多くの Laravel パイプラインは、実行のたびに PHP 拡張、Node.js、データベースクライアントのインストール
から始まります。共有ランナーでは `gd`、`intl`、`redis` のコンパイルだけで数分かかり、それがジョブごとに
繰り返されます。

`laravel-ci` はそれらをすべて用意済みです：

- **高速** — ジョブで何もインストールする必要はありません。拡張、Composer、Node.js、クライアントは
  すでに入っています。
- **網羅的** — Laravel アプリの lint、型チェック、テスト（SQLite、MySQL、PostgreSQL）、アセットのビルド、
  ブラウザテスト、デプロイに必要なものがすべて揃っています。
- **テスト済み** — 公開前に、すべてのイメージを新規 Laravel アプリで SQLite、MySQL 8.4、PostgreSQL 17
  に対して検証しています。
- **最新** — 公式 `php`・`node` イメージと Debian のセキュリティパッチをもとに毎週再ビルドしています。
- **信頼できる** — マルチアーキテクチャ（amd64 と arm64 をネイティブにビルド）、Sigstore 署名、SBOM と
  ビルドの来歴（provenance）付き。
- **ポータブル** — ごく普通の Docker イメージです。GitHub Actions、GitLab、Bitbucket、CircleCI、Azure、
  Jenkins、Woodpecker、Drone、あるいは手元の PC でも動きます。

## クイックスタート

```bash
docker run --rm -it -v "$PWD:/app" -w /app happones/laravel-ci-image:8.4 bash
```

```bash
composer install && php artisan test
npm ci && npm run build
```

## タグ

イメージは Docker Hub に
[`happones/laravel-ci-image`](https://hub.docker.com/r/happones/laravel-ci-image) として、
`linux/amd64` と `linux/arm64` 向けに公開しています。

| タグ | PHP | バリアント | 種類 |
| --- | --- | --- | --- |
| `8.5`, `latest` | 8.5 | base | ローリング |
| `8.4` | 8.4 | base | ローリング |
| `8.3` | 8.3 | base | ローリング |
| `8.5-browser`, `browser` | 8.5 | browser | ローリング |
| `8.4-browser` | 8.4 | browser | ローリング |
| `8.3-browser` | 8.3 | browser | ローリング |
| `8.4-1.0.0`, `8.4-1.0` | 8.4 | base | リリース |
| `8.4-browser-1.0.0`, `8.4-browser-1.0` | 8.4 | browser | リリース |

- **ローリングタグ**（`8.4`、`8.4-browser`、`latest`）はリリースと週次の再ビルドのたびに更新されるため、
  常に最新の PHP パッチリリースとセキュリティ修正を含みます。最新を追いたい場合に使ってください。
- **リリースタグ**（`8.4-1.0.0`）は変わりません。再現可能なビルドが必要な場合は、これを使うか
  ダイジェストを固定してください（`happones/laravel-ci-image:8.4@sha256:…`）。
- **バリアント**：`base` はほぼすべてのパイプラインに対応します。`browser` は Laravel Dusk、Pest の
  ブラウザテスト、Playwright 用に Chromium を追加します（非圧縮で約 0.8 GB 増）。

## 含まれるもの

| | `base` | `browser` |
| --- | :---: | :---: |
| Debian 13 (trixie) | ✅ | ✅ |
| PHP 8.3 / 8.4 / 8.5（公式 `php:*-cli` イメージ） | ✅ | ✅ |
| Composer 2 | ✅ | ✅ |
| Node.js 24 LTS、npm、npx | ✅ | ✅ |
| Corepack と `pnpm`・`yarn` | ✅ | ✅ |
| MySQL/MariaDB クライアント（`mysql`、`mysqldump`） | ✅ | ✅ |
| PostgreSQL 17 クライアント（`psql`、`pg_dump`） | ✅ | ✅ |
| SQLite 3 | ✅ | ✅ |
| git、curl、jq、rsync、openssh-client、zip、unzip、xz、gnupg、librsvg2-bin（`rsvg-convert`） | ✅ | ✅ |
| Chromium と ChromeDriver（同一バージョン） | | ✅ |
| Playwright のシステムライブラリ、フォント（Liberation、Noto 絵文字）、Xvfb | | ✅ |

**PHP 拡張**：`bcmath`、`ctype`、`curl`、`dom`、`exif`、`fileinfo`、`filter`、`gd`、`gmp`、`iconv`、
`intl`、`mbstring`、`opcache`、`openssl`、`pcntl`、`pcov`、`pdo_mysql`、`pdo_pgsql`、`pdo_sqlite`、
`pgsql`、`redis`、`session`、`sockets`、`sodium`、`sqlite3`、`tokenizer`、`xml`、`zip`、`zlib`。
他の拡張が必要なら `EXTRA_PHP_EXTENSIONS` を使ってください（[ビルド引数](#独自バリアントのビルド)を参照）。

**PHP の設定**は CI 向けに調整済みです：メモリと実行時間の制限なし、CLI で OPcache 有効、UTC、エラーは
stderr へ。いずれもジョブごとに[環境変数](#実行時の設定)で変更できます。

## CI/CD での使い方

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

## レシピ

### 並列テスト

`php artisan test --parallel` はプロセスごとにデータベース（`testing_test_1`、`testing_test_2`、…）を
作成するため、データベースユーザーにはデータベース作成権限が必要です。公式 MySQL イメージでは `root` で
接続するか、ユーザーに `testing%` を付与してください。`--processes` はランナーの CPU 数に合わせます：

```bash
php artisan test --parallel --processes="$(nproc)"
```

### スキーマダンプ

何百ものマイグレーションを実行する代わりに
[`php artisan schema:dump`](https://laravel.com/docs/migrations#squashing-migrations) の結果を読み込むと、
各プロセスの最初のテストが大幅に速くなります。Laravel はダンプを `mysql` / `psql` クライアントで読み込み
ます。これらは同梱されており、MySQL 8.x、MariaDB、PostgreSQL で動作します。マイグレーションが挿入する
データはダンプに含まれないため、`Illuminate\Database\Events\SchemaLoaded` イベントで書き直してください。

### コードカバレッジ

PCOV が読み込まれ、有効になっています：

```bash
php artisan test --coverage --min=80
```

不要な場所では無効にできます（少し速くなります）：`PHP_PCOV_ENABLED=0`。

### ブラウザテスト

`-browser` タグを使います。

**Laravel Dusk** — 同梱の ChromeDriver を使います（同梱の Chromium とバージョンが一致し、Dusk が
ダウンロードできない arm64 にも対応しています）：

```bash
chromedriver --port=9515 &
php artisan serve --host=127.0.0.1 --port=8000 &
DUSK_DRIVER_URL=http://127.0.0.1:9515 APP_URL=http://127.0.0.1:8000 php artisan dusk
```

`tests/DuskTestCase.php` では、`DUSK_DRIVER_URL` が設定されている場合は `startChromeDriver()` を
スキップし、Chrome のオプションに `--headless=new`、`--no-sandbox`、`--disable-dev-shm-usage` を追加して
ください（コンテナは root で動作し、`/dev/shm` が小さいため）。

**Pest のブラウザテスト / Playwright** — システムライブラリはインストール済みなので、プロジェクトの
Playwright が必要とするブラウザのインストールに root も apt も不要です：

```bash
npx playwright install chromium
./vendor/bin/pest
```

または Playwright の `executablePath` で同梱の Chromium（`CHROME_BIN=/usr/bin/chromium`）を再利用できます。

### キャッシュ

イメージはプロジェクトのパスを変更しません。CI がサポートするものをキャッシュしてください：

| 対象 | パス |
| --- | --- |
| Composer のダウンロード | `$COMPOSER_HOME/cache`（`/composer/cache`）、または `composer.lock` をキーにした `vendor/` |
| npm | `~/.npm`、または `package-lock.json` をキーにした `node_modules/` |
| pnpm ストア | `pnpm_config_store_dir=.cache/pnpm` を設定し（pnpm 11+ は `npm_config_*` を無視）、`.cache/pnpm` をキャッシュ |
| Playwright のブラウザ | `~/.cache/ms-playwright` |

### SSH でのデプロイ

`openssh-client`、`rsync`、Composer が含まれているため、[Laravel Envoy](https://laravel.com/docs/envoy)
や [Deployer](https://deployer.org) などのツールがそのまま動きます：

```bash
eval "$(ssh-agent -s)" && echo "$SSH_PRIVATE_KEY" | ssh-add -
composer global require laravel/envoy && envoy run deploy
```

## 実行時の設定

ジョブで以下の環境変数を設定するだけで、再ビルドは不要です。PHP 関連の変数は
`/usr/local/etc/php/conf.d/zz-ci.ini` が読み込みます（PHP 8.3+ は ini ファイルでのデフォルト値に対応）。

| 変数 | デフォルト | 効果 |
| --- | --- | --- |
| `PHP_MEMORY_LIMIT` | `-1` | `memory_limit` |
| `PHP_OPCACHE_ENABLE_CLI` | `1` | CLI スクリプト（テスト、artisan）の OPcache |
| `PHP_PCOV_ENABLED` | `1` | PCOV カバレッジドライバー |
| `PHP_DISPLAY_ERRORS` | `stderr` | `display_errors` |
| `PHP_UPLOAD_MAX_FILESIZE` | `100M` | `upload_max_filesize` |
| `PHP_POST_MAX_SIZE` | `100M` | `post_max_size` |
| `TZ` | `UTC` | システムのタイムゾーンと `date.timezone` |
| `COMPOSER_HOME` | `/composer` | Composer のホーム。`/composer/vendor/bin` のグローバルコマンドは `PATH` に含まれます |
| `COMPOSER_ALLOW_SUPERUSER` | `1` | Composer を root で警告なしに実行 |
| `COREPACK_ENABLE_DOWNLOAD_PROMPT` | `0` | Corepack が固定された pnpm/yarn を確認なしでダウンロード |
| `CHROME_BIN`（browser） | `/usr/bin/chromium` | Dusk、Puppeteer、Playwright 用の Chromium のパス |
| `CHROMEDRIVER_BIN`（browser） | `/usr/bin/chromedriver` | ChromeDriver のパス |

## 独自バリアントのビルド

```bash
git clone https://github.com/happones/laravel-ci-image.git && cd laravel-ci-image

docker buildx build --target base \
  --build-arg PHP_VERSION=8.4 \
  --build-arg EXTRA_PHP_EXTENSIONS="imagick xdebug soap" \
  --build-arg EXTRA_APT_PACKAGES="ghostscript poppler-utils" \
  -t my/laravel-ci:8.4 .
```

| 引数 | デフォルト | 説明 |
| --- | --- | --- |
| `PHP_VERSION` | `8.4` | 公式 `php:<version>-cli` イメージの PHP バージョン（`8.3`、`8.4`、`8.5`、または `8.4.15` のようなパッチ） |
| `NODE_VERSION` | `24` | Node.js のメジャー（または正確な）バージョン。公式 `node` イメージからコピー |
| `DEBIAN_RELEASE` | `trixie` | 両ベースイメージの Debian リリース（`trixie`、`bookworm`） |
| `COMPOSER_VERSION` | `2` | 公式 `composer` イメージのタグ（`2`、`2.8`、`latest`） |
| `PHP_EXTENSION_INSTALLER_VERSION` | `2` | [`mlocati/php-extension-installer`](https://github.com/mlocati/docker-php-extension-installer) のタグ |
| `PHP_EXTENSIONS` | `bcmath exif gd gmp intl opcache pcntl pcov pdo_mysql pdo_pgsql pgsql redis sockets zip` | インストールする拡張。リストを置き換えてイメージを軽量化できます |
| `EXTRA_PHP_EXTENSIONS` | _（空）_ | 追加する拡張。[インストーラーの構文](https://github.com/mlocati/docker-php-extension-installer#supported-php-extensions)が使えます（`imagick`、`xdebug`、`swoole`、`mongodb-1.20.0`…） |
| `EXTRA_APT_PACKAGES` | _（空）_ | 追加する Debian パッケージ |
| `PNPM_VERSION` | _（空）_ | pnpm の特定バージョンをグローバルに事前インストール（`10`、`10.18.0`）。未指定なら Corepack が `package.json` のバージョンを使います |
| `PLAYWRIGHT_VERSION`（browser） | `1` | システムライブラリをインストールする Playwright のバージョン |

ターゲット：`base` と `browser`。すべての組み合わせは `docker buildx bake`（[`docker-bake.hcl`](docker-bake.hcl)
を参照）や `make`（[CONTRIBUTING](CONTRIBUTING.md) を参照）でもビルドできます。

## イメージの検証

公開されるすべてのイメージは、このリポジトリのワークフローから [Sigstore](https://www.sigstore.dev) で
キーレス署名されています：

```bash
cosign verify happones/laravel-ci-image:8.4 \
  --certificate-identity-regexp '^https://github.com/happones/laravel-ci-image/\.github/workflows/build\.yml@refs/(heads/main|tags/v.+)$' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

ソフトウェア部品表（SBOM、SPDX）とビルドの来歴（SLSA）が添付されています：

```bash
docker buildx imagetools inspect happones/laravel-ci-image:8.4 --format '{{ json .SBOM }}'
docker buildx imagetools inspect happones/laravel-ci-image:8.4 --format '{{ json .Provenance }}'
```

## ビルドとリリースの流れ

```mermaid
flowchart LR
  A[push / pull request] --> L[Lint<br/>hadolint · docker build --check<br/>shellcheck · actionlint]
  L --> B[ビルド：PHP 3 種 × バリアント 2 種<br/>amd64 と arm64 のランナーで]
  B --> T[スモークテスト<br/>+ Laravel アプリ：SQLite、MySQL、PostgreSQL]
  T --> S[脆弱性スキャン]
  S -->|tag v*、毎週、手動| P[ダイジェストで push<br/>SBOM + 来歴]
  P --> M[マルチアーキテクチャのマニフェスト<br/>とタグ]
  M --> C[Cosign 署名]
  C -->|tag v*| R[GitHub リリース<br/>Docker Hub の説明]
```

- **プルリクエストと push** ではすべてのイメージをビルドしてテストしますが、何も公開しません。
- **バージョンタグ**（`v1.2.0`）でリリースタグを公開し、ローリングタグを更新します。
- **毎週月曜日**に最新のベースイメージでローリングタグを再ビルドします。
- GitHub Actions はコミット SHA で固定し、Dependabot が最新に保ちます。

公開には 2 つのリポジトリ secret、`DOCKERHUB_USERNAME` と `DOCKERHUB_TOKEN`（読み取り・書き込み・削除
権限を持つ Docker Hub のアクセストークン）が必要です。任意で変数 `DOCKERHUB_IMAGE`（デフォルト
`happones/laravel-ci-image`）も設定できます。

## コントリビュート

コントリビュートを歓迎します。[コントリビュートガイド](CONTRIBUTING.md)と[行動規範](CODE_OF_CONDUCT.md)を
お読みください。この README の翻訳も歓迎します：[翻訳の追加](CONTRIBUTING.md#adding-a-translation-of-the-readme)
を参照してください。

## セキュリティ

[セキュリティポリシー](SECURITY.md)を参照してください。脆弱性は
[GitHub Security Advisories](https://github.com/happones/laravel-ci-image/security/advisories/new)
から非公開で報告してください。

## ライセンス

[MIT](LICENSE) © happones
