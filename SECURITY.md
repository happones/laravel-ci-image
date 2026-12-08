# Security Policy

## Supported tags

| Tag | Supported |
| --- | --- |
| Rolling tags (`8.5`, `8.4`, `8.3`, `latest`, `browser`, `*-browser`) | ✅ Rebuilt every week with the latest base images and security patches |
| The latest release tags (`8.4-1.2.3`) | ✅ |
| Older release tags | ❌ Frozen: use a rolling tag or the latest release |
| PHP versions past their [end of life](https://www.php.net/supported-versions.php) | ❌ Removed from the build |

## Reporting a vulnerability

Please **do not open a public issue**. Report it privately through
[GitHub Security Advisories](https://github.com/happones/laravel-ci-image/security/advisories/new).
You will get an answer within 5 business days.

Vulnerabilities in the base images (`php`, `node`, Debian packages) are fixed
upstream and reach this image on the next weekly rebuild. Every published image
is scanned, signed with Sigstore (keyless) and ships an SBOM and build
provenance; see the README to verify them.
