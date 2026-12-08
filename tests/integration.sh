#!/usr/bin/env bash
# End-to-end check of the image the way a Laravel pipeline uses it: a fresh
# Laravel app, its test suite on SQLite, MySQL and PostgreSQL, Laravel's schema
# dump and load (which shell out to the database clients), and the Vite build.
#
# Needs MySQL and PostgreSQL reachable at DB_HOST_MYSQL / DB_HOST_PGSQL
# (defaults: 127.0.0.1), user root/postgres, password "password".
set -euo pipefail

mysql_host="${DB_HOST_MYSQL:-127.0.0.1}"
pgsql_host="${DB_HOST_PGSQL:-127.0.0.1}"
app="$(mktemp -d)/app"

step() { printf '\n\033[1m▶ %s\033[0m\n' "$1"; }

step "Database clients reach the servers"
mysql -h "${mysql_host}" -uroot -ppassword -e 'SELECT VERSION();'
PGPASSWORD=password psql -h "${pgsql_host}" -U postgres -c 'SELECT version();' -tA

step "New Laravel application"
composer create-project laravel/laravel "${app}" --prefer-dist --no-progress --quiet
cd "${app}"

step "Test suite on SQLite"
php artisan test --compact

run_on() {
  local connection="$1" host="$2" user="$3" database="laravel_ci"
  step "Migrations, schema dump and schema load on ${connection}"
  if [[ "${connection}" == "mysql" ]]; then
    mysql -h "${host}" -uroot -ppassword -e "DROP DATABASE IF EXISTS ${database}; CREATE DATABASE ${database};"
  else
    PGPASSWORD=password psql -h "${host}" -U postgres -c "DROP DATABASE IF EXISTS ${database};" -c "CREATE DATABASE ${database};"
  fi
  export DB_CONNECTION="${connection}" DB_HOST="${host}" DB_DATABASE="${database}" DB_USERNAME="${user}" DB_PASSWORD=password
  php artisan migrate --force
  php artisan schema:dump --prune
  php artisan migrate:fresh --force
  php artisan test --compact
  rm -rf database/schema
  git checkout -q -- database/migrations 2>/dev/null || true
  unset DB_CONNECTION DB_HOST DB_DATABASE DB_USERNAME DB_PASSWORD
}

git init -q && git add -A && git -c user.email=ci@example.com -c user.name=ci commit -qm init
run_on mysql "${mysql_host}" root
run_on pgsql "${pgsql_host}" postgres

step "Frontend build (npm)"
npm install --no-fund --no-audit --loglevel=error
npm run build

echo; echo "Integration passed"
