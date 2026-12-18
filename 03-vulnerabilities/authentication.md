# 🔑 Authentication & 2FA Flaws

## Where to look
Login, registration, password reset, email/phone change, 2FA/MFA, session management, "remember me", magic links, SSO.

## Account enumeration
- Different message/response/timing for valid vs invalid username on login, register, reset, 2FA.
- Report only if the program cares (many consider it low/informational).

## Password reset (high-value)
- **Host header poisoning**: reset link built from `Host`/`X-Forwarded-Host` → set it to your domain → token leaks to you ([host-header.md](host-header.md)).
- Token predictability (sequential, short, timestamp-based), no expiry, reusable, not invalidated after use.
- Token leaked in `Referer` to third-party resources on the reset page.
- Reset token for account A accepts account B's email/ID (parameter tampering) → ATO.
- Account takeover via response manipulation (change `success:false`→`true`).

## 2FA / MFA bypass
- Navigate directly to post-2FA page (missing server-side state check).
- Response manipulation (`"verified":false` → `true`, change status code handling).
- No rate limit on the code → brute force (6-digit = 1M, often crackable).
- Code reuse / not tied to session / backup codes weak / "remember device" forgeable.
- Disable 2FA endpoint without re-auth; or add attacker's 2FA to victim account via IDOR.
- OTP leaked in response body / separate endpoint.

## Session management
- Session not invalidated on logout / password change / 2FA enable.
- Long-lived JWTs that can't be revoked ([jwt.md](jwt.md)).
- Session fixation (app accepts a pre-set session id).
- Concurrent sessions / token reuse after role change.

## Impact
Full ATO (Critical/High depending on interaction needed). Chain with other bugs → see [account-takeover.md](account-takeover.md).

## Fix
Constant-time responses, strong random tokens with short TTL + single use, bind tokens to account+session, rate limit + lockout, re-auth for sensitive changes, invalidate sessions properly, don't trust `Host` for links.

## References
- [PortSwigger Authentication](https://portswigger.net/web-security/authentication) · [OAuth](https://portswigger.net/web-security/oauth)
