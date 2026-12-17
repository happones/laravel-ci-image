#!/usr/bin/env bash
# Checks what every laravel-ci image must provide. Runs inside the image:
#   docker run --rm -v "$PWD/tests:/tests:ro" IMAGE bash /tests/smoke.sh [base|browser] [php-version]
set -euo pipefail

variant="${1:-base}"
expected_php="${2:-}"
failures=0

pass() { printf '  \033[32m✓\033[0m %s\n' "$1"; }
fail() { printf '  \033[31m✗\033[0m %s\n' "$1"; failures=$((failures + 1)); }
expect() {
  local label="$1" actual="$2" wanted="$3"
  if [[ "${actual}" == "${wanted}" ]]; then pass "${label}"; else fail "${label} (got '${actual}', expected '${wanted}')"; fi
}
check() {
  local label="$1"; shift
  if output="$("$@" 2>&1)"; then pass "${label}: ${output%%$'\n'*}"; else fail "${label}: ${output%%$'\n'*}"; fi
}

echo "PHP"
php_version="$(php -r 'echo PHP_MAJOR_VERSION.".".PHP_MINOR_VERSION;')"
if [[ -z "${expected_php}" || "${php_version}" == "${expected_php}" ]]; then pass "php ${php_version}"; else fail "php ${php_version}, expected ${expected_php}"; fi

modules="$(php -m)"
for extension in bcmath ctype curl dom exif fileinfo filter gd gmp intl json mbstring openssl pcntl pcov pdo pdo_mysql pdo_pgsql pdo_sqlite pgsql redis session sockets sqlite3 tokenizer xml zip "Zend OPcache"; do
  if grep -qix "${extension}" <<<"${modules}"; then pass "extension ${extension}"; else fail "extension ${extension} missing"; fi
done

expect "memory_limit -1" "$(php -r 'echo ini_get("memory_limit");')" "-1"
expect "PHP_MEMORY_LIMIT overrides memory_limit" "$(PHP_MEMORY_LIMIT=512M php -r 'echo ini_get("memory_limit");')" "512M"
expect "opcache.enable_cli on" "$(php -r 'echo ini_get("opcache.enable_cli");')" "1"
expect "PHP_PCOV_ENABLED=0 turns PCOV off" "$(PHP_PCOV_ENABLED=0 php -r 'echo ini_get("pcov.enabled");')" "0"

echo "Tools"
check composer composer --version --no-ansi
check node node --version
check npm npm --version
check npx npx --version
check corepack corepack --version
for shim in pnpm yarn; do
  if [[ -x "$(command -v "${shim}")" ]]; then pass "${shim} shim (Corepack)"; else fail "${shim} shim missing"; fi
done
for tool in git curl jq unzip zip rsync ssh xz gpg; do
  if command -v "${tool}" >/dev/null; then pass "${tool}"; else fail "${tool} missing"; fi
done
check rsvg-convert rsvg-convert --version
svg='<svg xmlns="http://www.w3.org/2000/svg" width="8" height="8"><rect width="8" height="8"/></svg>'
expect "rsvg-convert renders an SVG to PNG" "$(rsvg-convert <<<"${svg}" | php -r 'echo getimagesizefromstring(stream_get_contents(STDIN))["mime"] ?? "";')" "image/png"

echo "Database clients"
check mysql mysql --version
check mysqldump mysqldump --version
check psql psql --version
check pg_dump pg_dump --version
check sqlite3 sqlite3 --version

if [[ "${variant}" == "browser" ]]; then
  echo "Browser"
  check chromium chromium --version
  check chromedriver chromedriver --version
  if grep -q 'laravel-ci' <<<"$(chromium --headless --no-sandbox --disable-gpu --dump-dom 'data:text/html,<p id=x>laravel-ci</p>' 2>/dev/null)"; then
    pass "chromium renders a page headless"
  else
    fail "chromium cannot render a page headless"
  fi
fi

if (( failures > 0 )); then
  echo "${failures} check(s) failed"; exit 1
fi
echo "All checks passed"
