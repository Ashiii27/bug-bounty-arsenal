# 🧯 Mishandling of Exceptional Conditions (Fail-Open)

**A10, new in OWASP Top 10:2025.** Bugs that appear when the app hits an abnormal/edge condition and handles it insecurely.

## The idea
Security decisions should **fail closed** (deny) on error. Many bugs come from code that fails **open** (allow) when something unexpected happens.

## Where to look / test
- **Auth/authz that errors → allows**: malformed token, unexpected type, timeout to an auth service → request proceeds? (Send garbage where a token/role is expected.)
- **Partial failure**: step 2 of 3 errors but the action still commits (no transaction) — overlaps [business logic](business-logic.md) & [race conditions](race-conditions.md).
- **Verbose errors** leaking internals ([info-disclosure-misconfig.md](info-disclosure-misconfig.md)).
- **Unhandled exceptions → different code path**: e.g. validation throws and is caught by a generic handler that returns success.
- **Resource exhaustion handling**: what happens when quota/rate-limit backend is down — does it stop limiting?
- **Type/edge inputs**: null, empty, huge, wrong type, unexpected enum → does a check get skipped?
- **Default-allow**: feature flags / permission lookups that default to permissive on a miss.

## How to demonstrate
Trigger the abnormal condition (malformed input, dependency unavailable where you can simulate, unexpected sequence) and show the security control was skipped and what that let you do.

## Impact
Auth/authz bypass, inconsistent data, info leaks — scored by what the skipped control protected.

## Fix
Fail closed by default, explicit deny on error, transactional integrity, generic error responses, don't let exceptions select a permissive path.
