# 🔗 OAuth / OIDC / SAML

Rich, high-value area: auth flows are complex and easy to misconfigure.

## OAuth 2.0 / OIDC
### Where to look
"Login with Google/GitHub/Facebook", account linking, third-party integrations, the `redirect_uri`, `state`, `scope`, `response_type` params.

### Tests
- **`redirect_uri` validation**: can you register/supply an arbitrary or attacker-controlled redirect? Try:
  - Subdomain, path traversal, open redirect on an allowed host, `redirect_uri=https://allowed.com/../../evil`, appended params, `&`, `#`, `@`, extra slashes, case
  - Leak `code`/`token` to your host → exchange → ATO
- **`state` missing / not validated**: CSRF on the login (force-login / account linking CSRF).
- **Account linking**: link your social account to victim's local account, or register local with victim email then SSO merges → pre-account takeover.
- **`response_type=token` (implicit)** leaks access token in URL fragment → open redirect/referer leak.
- **Scope upgrade**, **mix-up attacks** (multi-IdP), **PKCE downgrade**, reusing/replaying `code`.
- Access token accepted from a different client / audience not checked.

## SAML
### Tests
- **Signature not verified** (remove `<Signature>`, change assertion) → impersonate any user.
- **XML Signature Wrapping (XSW)**: add a second assertion the app reads but the signature doesn't cover.
- **Comment injection**: `admin<!---->@evil.com` parsed as `admin@...`.
- **XXE** in the SAML XML ([xxe.md](xxe.md)).
- Recipient/audience/`NotOnOrAfter` not validated; assertion replay.
- Tools: Burp **SAML Raider**.

## Impact
Authentication bypass / ATO (often Critical).

## Fix
Exact `redirect_uri` match, mandatory `state`+PKCE, validate `iss`/`aud`/signature/expiry, verify SAML signatures over the whole assertion, canonical email parsing.

## References
- [PortSwigger OAuth](https://portswigger.net/web-security/oauth) · [OAuth 2.0 Security BCP (RFC 9700)](https://datatracker.ietf.org/doc/rfc9700/)
