# ↪️ Open Redirect

## What it is
App redirects to a user-controlled URL without validation. Low on its own, but a great **chaining primitive**.

## Where to look
`?redirect=`, `?next=`, `?url=`, `?return=`, `?returnTo=`, `?continue=`, `?dest=`, `?callback=`, login/logout flows, OAuth `redirect_uri`, email links.

## How to test
```
?next=https://evil.com
?next=//evil.com
?next=/\evil.com
?next=https:evil.com
?next=https://target.com@evil.com
?next=https://target.com.evil.com
?next=%2f%2fevil.com
?next=/%09/evil.com      (tab)
?next=https://evil%E3%80%82com   (unicode dot)
```
Check both HTTP 30x `Location` and JS-based (`location = ...`) redirects.

## Why it matters (chaining)
- **OAuth token theft**: open redirect on an allowed `redirect_uri` host → leak `code`/`token` ([oauth-oidc-saml.md](oauth-oidc-saml.md))
- **SSRF filter bypass**: your allowed URL 302s to internal ([ssrf.md](ssrf.md))
- **Credential/CSRF-token phishing**, bypass of link-safety checks
- **XSS**: if redirect uses `javascript:` scheme

## Impact
Alone: often Low/Informational. Chained: High/Critical. Always report with a chain if you can.

## Fix
Allow-list redirect targets, use relative paths only, map tokens→URLs server-side, validate scheme+host.

## References
- [PayloadsAllTheThings: Open Redirect](https://github.com/swisskyrepo/PayloadsAllTheThings/tree/master/Open%20Redirect)
