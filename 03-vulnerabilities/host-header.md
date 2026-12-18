# 🏠 Host Header Attacks

## What it is
App trusts the `Host` (or `X-Forwarded-Host`) header to build URLs, route, or make security decisions.

## Where to look
Password-reset links, email links, absolute redirects, cache keys, SSO/OIDC issuer URLs, multi-tenant routing, `<script>`/`<link>` src generation.

## Tests
```
Host: evil.com
Host: target.com
X-Forwarded-Host: evil.com
X-Host: evil.com
Host: target.com:evil.com
(duplicate Host headers; absolute URL in request line)
```
Classic wins:
- **Password reset poisoning**: reset email links to `evil.com/reset?token=...` → victim clicks → token to attacker → ATO.
- **Cache poisoning** via `X-Forwarded-Host` reflected in cached page ([cache-poisoning-deception.md](cache-poisoning-deception.md)).
- **SSRF / routing bypass** to internal vhosts.
- **Web-cache / password-reset** combos.

## Impact
ATO (reset poisoning), cache poisoning, SSRF. Medium–Critical by chain.

## Fix
Use a configured canonical domain for all generated URLs, validate `Host` against an allow-list, ignore `X-Forwarded-*` unless from trusted proxy.

## References
- [PortSwigger Host header](https://portswigger.net/web-security/host-header)
