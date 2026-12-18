# 👤 Account Takeover (ATO) Chains

ATO is an *outcome*, usually reached by chaining smaller issues. This page is a thinking map.

## Common ATO paths
| Path | Building blocks |
|---|---|
| Password-reset takeover | Host header poisoning / predictable token / token not bound to user ([authentication.md](authentication.md)) |
| OAuth takeover | `redirect_uri` flaw + open redirect → code/token theft; or email-based account linking ([oauth-oidc-saml.md](oauth-oidc-saml.md)) |
| Pre-account takeover | Attacker registers with victim's email before they sign up via SSO; account merges |
| XSS → ATO | Steal session/CSRF token, then change email/password ([xss.md](xss.md)) |
| IDOR → ATO | Change victim's email/phone/password via object reference ([access-control-idor.md](access-control-idor.md)) |
| JWT forgery | `alg:none`, weak secret, `jku`/`kid` abuse ([jwt.md](jwt.md)) |
| Response manipulation | Flip `success`/`verified` flags in multi-step flows |
| 2FA bypass + credential stuffing | Weak MFA + leaked creds |
| Email change without verification | Change to attacker email, then reset |

## How to demonstrate (ethically)
Use **two of your own accounts**. Show A fully taking over B. Capture:
- The exact chained requests in order
- Before/after state proving control (e.g. logged in as B, B's email now yours)
- Clear impact statement and preconditions (interaction needed? victim must click?)

**Never** take over a real user's account. If a flaw only reproduces against real users, describe it and prove the primitive on your own accounts.

## Severity drivers
- **No interaction** (1-click or 0-click) → higher
- **Pre-auth** / any-account → higher than self-only
- Scope of accounts affected (any user vs specific conditions)
