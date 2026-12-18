# 🎭 Cross-Site Request Forgery (CSRF)

## What it is
A victim's browser is tricked into sending a state-changing request to a site where they're authenticated, using their cookies.

## Where to look
State-changing actions that rely on **cookies** for auth and lack anti-CSRF protection: change email/password, change settings, transfer, add team member, delete, make purchase, link OAuth account.

## How to test
1. Capture the request. Is auth via cookie only (no `Authorization` header, no custom header)?
2. Check for a CSRF token: is it validated? Try:
   - Remove the token param entirely
   - Empty token
   - Use another user's valid token
   - Change method (POST→GET)
   - Token tied to session? Swap sessions.
3. Check `SameSite` cookie attribute: `None` = cross-site sent; `Lax`/`Strict` limits it (but Lax allows top-level GET navigations — GET-based state changes still exploitable).
4. Check if JSON endpoints accept `Content-Type: text/plain` or form encoding (simple request, no preflight).
5. Build a PoC (auto-submitting form / fetch) and confirm as the victim account.

## Bypasses
- Token not validated on all methods / only checked if present
- CORS misconfig lets you read the token ([cors.md](cors.md))
- Weak `SameSite` + GET sinks; or `SameSite=Lax` bypass via method override
- Content-type confusion to avoid preflight

## Impact
Depends on the action: CSRF to change email → ATO (High). Logout CSRF alone is usually out of scope/low.

## Fix
Anti-CSRF tokens (synchronizer/double-submit) validated server-side, `SameSite=Lax`/`Strict`, require re-auth for sensitive changes, check `Origin`/`Referer` for non-GET.

## References
- [PortSwigger CSRF](https://portswigger.net/web-security/csrf)
