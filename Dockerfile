# syntax=docker/dockerfile:1
# check=error=true

# ------------------------------------------------------------------------------
# laravel-ci — a CI/CD image for Laravel and PHP projects.
#
# Targets:
#   base     PHP + the extensions Laravel needs, Composer, Node.js (npm, pnpm and
#            yarn through Corepack), database clients and the usual CLI tools.
#   browser  base + Chromium, ChromeDriver and Playwright's system libraries, for
#            Laravel Dusk, Pest browser tests and Playwright.
#
# Every input is a build argument, documented in the README.
# ------------------------------------------------------------------------------

ARG PHP_VERSION=8.4
ARG NODE_VERSION=24
ARG DEBIAN_RELEASE=trixie
ARG COMPOSER_VERSION=2
ARG PHP_EXTENSION_INSTALLER_VERSION=2

FROM node:${NODE_VERSION}-${DEBIAN_RELEASE}-slim AS node
FROM composer:${COMPOSER_VERSION} AS composer
FROM mlocati/php-extension-installer:${PHP_EXTENSION_INSTALLER_VERSION} AS php-extension-installer

# ------------------------------------------------------------------------------
FROM php:${PHP_VERSION}-cli-${DEBIAN_RELEASE} AS base

ARG PHP_EXTENSIONS="bcmath exif gd gmp intl opcache pcntl pcov pdo_mysql pdo_pgsql pgsql redis sockets zip"
ARG EXTRA_PHP_EXTENSIONS=""
ARG EXTRA_APT_PACKAGES=""
ARG PNPM_VERSION=""

LABEL org.opencontainers.image.title="laravel-ci" \
      org.opencontainers.image.description="CI/CD image for Laravel: PHP, Composer, Node.js, database clients and (browser variant) Chromium for Dusk and Playwright." \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.source="https://github.com/happones/laravel-ci-image" \
      org.opencontainers.image.documentation="https://github.com/happones/laravel-ci-image#readme"

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    TZ=UTC \
    COMPOSER_ALLOW_SUPERUSER=1 \
    COMPOSER_HOME=/composer \
    COMPOSER_NO_INTERACTION=1 \
    COREPACK_ENABLE_DOWNLOAD_PROMPT=0 \
    COREPACK_HOME=/usr/local/share/corepack \
    PATH=/composer/vendor/bin:$PATH

# System tools and database clients. The MySQL client is MariaDB's (Debian's
# default-mysql-client): it talks to MySQL 8.x, and Laravel's schema:dump and
# schema loading need it.
# hadolint ignore=DL3008
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates curl git gnupg jq librsvg2-bin openssh-client procps rsync tzdata \
      unzip xz-utils zip \
      default-mysql-client postgresql-client sqlite3 \
      ${EXTRA_APT_PACKAGES} \
 && rm -rf /var/lib/apt/lists/*

# PHP extensions, through mlocati/docker-php-extension-installer, which also
# removes the build dependencies it pulled in. OPcache is built into PHP 8.5.
COPY --from=php-extension-installer /usr/bin/install-php-extensions /usr/local/bin/
# The list is split into words on purpose.
# hadolint ignore=SC2086
RUN set -eux; \
    extensions=""; \
    for extension in ${PHP_EXTENSIONS} ${EXTRA_PHP_EXTENSIONS}; do \
      if [ "${extension}" = "opcache" ] && php -r 'exit(PHP_VERSION_ID >= 80500 ? 0 : 1);'; then continue; fi; \
      extensions="${extensions} ${extension}"; \
    done; \
    install-php-extensions ${extensions}; \
    rm -rf /tmp/* /var/lib/apt/lists/*

COPY --from=composer /usr/bin/composer /usr/local/bin/composer

# Node.js from the official image, with npm, npx and Corepack (pnpm and yarn
# shims that run the version a project pins in package.json).
COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=node /usr/local/lib/node_modules /usr/local/lib/node_modules
RUN set -eux; \
    ln -s ../lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm; \
    ln -s ../lib/node_modules/npm/bin/npx-cli.js /usr/local/bin/npx; \
    if [ -d /usr/local/lib/node_modules/corepack ]; then \
      ln -s ../lib/node_modules/corepack/dist/corepack.js /usr/local/bin/corepack; \
    else \
      npm install --global --no-fund --no-audit corepack@0; \
    fi; \
    corepack enable; \
    if [ -n "${PNPM_VERSION}" ]; then corepack install --global "pnpm@${PNPM_VERSION}"; fi; \
    mkdir -p "${COMPOSER_HOME}"; \
    npm cache clean --force; \
    node --version; npm --version; composer --version

COPY rootfs/ /

CMD ["bash"]

# ------------------------------------------------------------------------------
FROM base AS browser

ARG PLAYWRIGHT_VERSION=1

ENV CHROME_BIN=/usr/bin/chromium \
    CHROMEDRIVER_BIN=/usr/bin/chromedriver \
    PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium \
    PUPPETEER_SKIP_DOWNLOAD=1

# Chromium and ChromeDriver from Debian (same version, amd64 and arm64), fonts
# for screenshots, and the system libraries Playwright's own browsers need, so
# `npx playwright install chromium` works without root or apt in the job.
# hadolint ignore=DL3008
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      chromium chromium-driver \
      fonts-liberation fonts-noto-color-emoji xvfb \
 && npx --yes "playwright@${PLAYWRIGHT_VERSION}" install-deps chromium \
 && npm cache clean --force \
 && rm -rf /var/lib/apt/lists/* /root/.npm \
 && chromium --version && chromedriver --version
