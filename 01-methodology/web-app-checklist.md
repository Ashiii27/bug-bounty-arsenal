# ✅ Web Application Testing Checklist

Copy this into your notes per target. Not every item applies to every app: tick what you've tested, cross out what's N/A.

## Recon & mapping
- [ ] Read program policy, scope, exclusions, rate limits
- [ ] Enumerate subdomains, live hosts, ports ([02-recon](../02-recon/README.md))
- [ ] Fingerprint tech (Wappalyzer, httpx `-td`, headers, error pages)
- [ ] Screenshot all hosts; triage interesting ones
- [ ] Crawl (katana) + historical URLs (gau, waybackurls)
- [ ] Extract endpoints, params, secrets from JS
- [ ] Content discovery (ffuf/feroxbuster) on key hosts
- [ ] Find API docs (`/swagger`, `/openapi.json`, `/api-docs`, `/graphql`)
- [ ] Check `robots.txt`, `sitemap.xml`, `security.txt`, `.well-known/*`
- [ ] Map roles, objects, workflows ([note template](../templates/app-map-notes.md))

## Authentication
- [ ] Username/email enumeration (login, register, reset): response/time differences
- [ ] Weak password policy / no lockout (only if in scope)
- [ ] Password reset: token entropy, expiry, reuse, leakage via Referer, **Host header poisoning**
- [ ] Reset token tied to the right account? (swap emails/IDs)
- [ ] Email change without re-auth or verification → ATO
- [ ] 2FA: skip step via direct navigation, response manipulation, code reuse, no rate limit, backup codes
- [ ] OAuth/OIDC: `redirect_uri` validation, `state` missing (CSRF login), account linking flaws, pre-account takeover
- [ ] SAML: signature wrapping, comment injection, missing signature checks (see [auth page](../03-vulnerabilities/authentication.md))
- [ ] "Remember me" / session tokens: predictability, scope, expiry
- [ ] Logout really invalidates session/refresh tokens?
- [ ] Sessions invalidated after password change?

## Authorization / access control (spend the most time here)
- [ ] IDOR on every object ID (read, update, delete) with a 2nd account
- [ ] Horizontal: user A → user B's data
- [ ] Vertical: user → admin functions (BFLA)
- [ ] Cross-tenant: org A member → org B resources
- [ ] Removed/downgraded user still has access?
- [ ] Hidden/disabled UI features still work via API?
- [ ] HTTP method switching (GET ↔ POST ↔ PUT ↔ PATCH ↔ DELETE)
- [ ] Old API versions (`/v1/` vs `/v2/`), mobile endpoints
- [ ] Mass assignment (`role`, `isAdmin`, `org_id`, `price`, `verified`)
- [ ] Unauthenticated access to "authenticated" endpoints
- [ ] Indirect references (UUID leaked elsewhere → used for IDOR)

## Input handling / injection
- [ ] Reflected, stored, DOM XSS: every input incl. headers, filenames, JSON
- [ ] SQLi / NoSQLi in params, JSON, headers, cookies, sort/order fields
- [ ] SSTI in templates, emails, PDFs, names
- [ ] Command injection in anything touching files, conversions, network tools
- [ ] XXE in XML, SOAP, SVG, DOCX/XLSX uploads, SAML
- [ ] SSRF in URL fetchers, webhooks, imports, PDF generators, image proxies
- [ ] Path traversal / LFI in file params, download endpoints, templates
- [ ] CRLF / header injection
- [ ] Open redirect (and chain with OAuth/SSRF)
- [ ] Prototype pollution (client & server JS)
- [ ] CSV/formula injection in exports (usually low, check policy)
- [ ] Email header / HTML injection in notifications

## Client-side
- [ ] CSP present & effective? (bypass via allowed CDNs, JSONP, `unsafe-inline`)
- [ ] CORS: reflected origin with credentials, `null` origin, subdomain trust
- [ ] postMessage handlers: origin checks, sinks
- [ ] Clickjacking on sensitive actions
- [ ] DOM clobbering, DOM-based open redirect
- [ ] Sensitive data in localStorage / JS / source maps
- [ ] Third-party script inclusion from takeover-able domains

## Business logic
- [ ] Negative / zero / huge quantities & prices
- [ ] Coupon/credit reuse, stacking, race conditions
- [ ] Skipping workflow steps (checkout, verification, approval)
- [ ] Trial / plan limits bypass (seats, projects, API quota)
- [ ] Referral abuse
- [ ] Currency / rounding issues
- [ ] Race conditions on single-use actions ([race-conditions.md](../03-vulnerabilities/race-conditions.md))

## Files
- [ ] Upload: extension/MIME/magic byte bypass, SVG/HTML XSS, polyglots
- [ ] Uploaded files served from main origin? Content-Type? Content-Disposition?
- [ ] Filename injection (XSS, path traversal)
- [ ] File access controls (direct links, predictable names, signed URL expiry)
- [ ] Image processing libs (ImageMagick, ExifTool, Ghostscript history)

## Infrastructure & config
- [ ] Subdomain takeover (dangling CNAMEs)
- [ ] Exposed `.git`, `.env`, backups, debug endpoints, actuator, phpinfo
- [ ] Default creds on admin panels (only if policy allows)
- [ ] Open cloud buckets (S3/GCS/Azure Blob) owned by target
- [ ] HTTP request smuggling, cache poisoning, cache deception
- [ ] Host header attacks
- [ ] Verbose errors / stack traces revealing secrets
- [ ] Exposed internal tools (Jenkins, Grafana, Kibana, Jupyter, Argo)

## API-specific → [api-security.md](../04-specialized/api-security.md)
## GraphQL → [graphql.md](../04-specialized/graphql.md)
## AI features → [ai-llm-security.md](../04-specialized/ai-llm-security.md)
