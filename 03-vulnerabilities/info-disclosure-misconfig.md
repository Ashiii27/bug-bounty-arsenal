# 🔍 Information Disclosure & Security Misconfiguration

**A02 on OWASP Top 10:2025** (Security Misconfiguration moved up to #2).

## Common exposures
| Thing | How to find |
|---|---|
| `.git/` exposed | `/.git/HEAD`, `/.git/config`; dump with [git-dumper](https://github.com/arthaud/git-dumper) |
| `.env`, config, backups | `/.env`, `*.bak`, `*.old`, `*.sql`, `*.zip`, `config.json`, content discovery |
| Source maps | `*.js.map` ([javascript-analysis.md](../02-recon/javascript-analysis.md)) |
| Debug endpoints | `/debug`, `/actuator`, `/actuator/env`, `/actuator/heapdump`, `/phpinfo.php`, Django debug page, stack traces |
| Spring Boot Actuator | `/actuator/*` → env, heapdump (creds), mappings, often → RCE via `jolokia`/`env` |
| Exposed dashboards | Grafana, Kibana, Jenkins, Jupyter, Airflow, Argo CD, Consul, etcd, phpMyAdmin, RabbitMQ, Prometheus |
| Default/weak creds | admin panels (test only if in scope) |
| Verbose errors | stack traces with paths, versions, SQL, secrets |
| Directory listing | `Index of /` |
| API keys/secrets | in JS, responses, headers, source maps |
| Metadata | EXIF in uploads, internal IPs in headers/errors |
| CORS/headers | ([cors.md](cors.md), security headers) |
| Backup/old subdomains | staging with debug on, no auth |

## How to test
- Nuclei exposure templates:
  ```bash
  nuclei -l live.txt -t http/exposures/ -t http/misconfiguration/ -t http/default-logins/ -rl 50
  ```
- Content discovery ([content-discovery.md](../02-recon/content-discovery.md)).
- `git-dumper`, `gitdorks`, source-map extraction.

## Reporting note
Rank by **what the exposed data enables**. A heapdump with live credentials or `.git` with source/secrets is High/Critical; a missing security header or server-version banner alone is usually informational. Always show impact (what secret, what it unlocks) — not just "found an endpoint".

## Fix
Disable debug in prod, remove `.git`/backups from webroot, authenticate dashboards, generic error pages, secret management, review default configs, security headers.
