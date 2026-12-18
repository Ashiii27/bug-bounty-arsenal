# 🧵 API Security (REST)

APIs are the dominant attack surface in modern apps. Mapped to the [OWASP API Security Top 10 (2023)](https://owasp.org/API-Security/editions/2023/en/0x00-header/).

## Find the API
- `/swagger-ui`, `/openapi.json`, `/v3/api-docs`, `/graphql`, `/api-docs`, `/redoc`
- Mobile app traffic (proxy the app), JS bundles, Postman/SwaggerHub public workspaces
- Old versions: `/v1/`, `/v2/`, `/beta/`, `/internal/`

## OWASP API Top 10 — what to test

| # | Risk | Test |
|---|---|---|
| API1 | **BOLA** (object-level authz) | Change object IDs across accounts/tenants ([IDOR](../03-vulnerabilities/access-control-idor.md)). The #1 API bug. |
| API2 | **Broken authentication** | Weak tokens, no expiry, JWT flaws, credential stuffing, no lockout ([auth](../03-vulnerabilities/authentication.md), [jwt](../03-vulnerabilities/jwt.md)) |
| API3 | **Broken object property authz** | Mass assignment (set `role`,`isAdmin`,`verified`); excessive data returned (API leaks fields the UI hides) |
| API4 | **Unrestricted resource consumption** | No rate limit, huge page sizes, expensive queries, cost/DoS |
| API5 | **BFLA** (function-level authz) | Call admin/privileged endpoints as a low-priv user; method swaps |
| API6 | **Unrestricted access to sensitive business flows** | Automate a flow meant to be manual (bulk purchase, scalping) |
| API7 | **SSRF** | URL params, webhooks ([ssrf](../03-vulnerabilities/ssrf.md)) |
| API8 | **Security misconfiguration** | CORS, verbose errors, missing hardening, default creds |
| API9 | **Improper inventory management** | Old/undocumented versions, staging APIs, deprecated endpoints with weaker checks |
| API10 | **Unsafe consumption of third-party APIs** | Trusting external API responses blindly |

## High-signal API moves
- **Mass assignment**: diff a GET response's fields, then send them all back in PUT/PATCH including privileged ones.
- **Excessive data exposure**: the API returns `ssn`, `passwordHash`, `internalNotes` that the UI filters client-side.
- **Version downgrade**: `/v2` enforces authz, `/v1` doesn't.
- **Method confusion**: `GET` blocked but `POST`/`PUT`/`DELETE` allowed; `HEAD`/`OPTIONS` leaks.
- **Content-type switching**: JSON ↔ form ↔ XML to dodge validation (and reach [XXE](../03-vulnerabilities/xxe.md)).
- **Parameter pollution**, array/object wrapping to confuse authz.
- **Pagination/filter IDOR**: `?org_id=`, `?user_id=`, `?filter=` returning others' data.

## Tooling
- Burp/Caido + import OpenAPI (Burp can parse specs)
- [Postman](https://www.postman.com/) collections from specs
- [kiterunner](https://github.com/assetnote/kiterunner) (content discovery with API routes)
- Autorize/AuthMatrix for authz matrices
- [mitmproxy2swagger](https://github.com/alufers/mitmproxy2swagger) to build a spec from captured traffic

## Fix (for your report)
Centralized object- & function-level authz, schema allow-lists (no mass assignment), return only needed fields, rate limiting, version inventory & deprecation, validate third-party data.
