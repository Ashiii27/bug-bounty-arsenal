# 🏁 Race Conditions

## What it is
Two+ requests processed concurrently hit a window where checks and actions aren't atomic (TOCTOU). Classic "limit-overrun" bugs.

## Where to look
Anything "once only" or balance-based: redeem coupon/gift card, withdraw/transfer funds, apply credit, vote/like once, claim username, accept invite, use 1-of-N license seat, OTP validation attempts, "verify" tokens, file upload dedup, rate-limit counters.

## How to test
Send many identical requests **simultaneously**:
- Burp Repeater **"Send group in parallel"** (single-packet attack for HTTP/2; last-byte sync for HTTP/1) — this is the modern, reliable method.
- [turbo intruder](https://github.com/PortSwigger/turbo-intruder) with `race-single-packet-attack.py`.
- Look for: coupon applied N times, balance going negative, multiple accounts on one invite, OTP attempts beyond the limit, two resources with the same "unique" value.

## Sub-types
- **Limit overrun**: redeem 1 coupon 10×.
- **Multi-endpoint / collision**: step A and step B interleave (e.g. apply credit while checking out).
- **Single-endpoint**: same request in parallel.
- **Partial construction**: act on an object mid-creation before validation completes.

## Impact
Financial (duplicate refunds/credits), bypass of one-time limits, OTP/anti-brute-force bypass. Often High.

## Fix
Atomic DB operations / row locks / unique constraints, idempotency keys, transactional checks, server-side counters with locking.

## References
- [PortSwigger race conditions](https://portswigger.net/web-security/race-conditions)
