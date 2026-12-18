# 🧠 Business Logic Flaws

**72% of surveyed researchers in 2026 named business logic as their top focus** — automation and AI can't understand what an app is *supposed* to do. This is where to differentiate yourself.

## What it is
The app works "as coded" but the workflow allows something it shouldn't. No malformed input needed — you use features in unintended ways.

## Mindset
For each feature ask:
- What's the intended sequence? Can I **skip, repeat, or reorder** steps?
- What values are assumed? Try **negative, zero, huge, decimal, different currency, overflow**.
- What's enforced only in the **UI/client** but not the server?
- What limits exist (quota, seats, trial)? Can I exceed them?
- What happens at **boundaries** (first/last item, concurrent actions → [race-conditions.md](race-conditions.md))?

## Common classes & where
| Class | Example |
|---|---|
| Price/quantity manipulation | Negative quantity refunds money; change price in request; decimal/rounding abuse |
| Coupon/credit abuse | Reuse single-use coupon, stack, apply after refund, race to apply many |
| Workflow bypass | Skip payment step and reach "order complete"; skip email/KYC verification; approve own request |
| Limit bypass | Exceed seat/project/API limits by hitting the API directly; reactivate trial |
| Currency confusion | Pay in a cheaper currency, or exploit FX rounding |
| Referral / loyalty abuse | Self-referral loops, point generation |
| State confusion | Cancel + use simultaneously; edit after submit/lock |
| Insufficient server validation | Client hides a field; send it anyway (mass assignment) |
| Replay | Re-submit a signed/one-time request |

## How to test
1. Map the happy path in Burp.
2. Replay steps out of order; drop steps; repeat value-bearing steps.
3. Tamper every numeric/boolean/enum field server-side.
4. Use two accounts / two orgs for approval & ownership logic.
5. Compare client-enforced vs server-enforced rules.

## Impact
Direct financial loss, free access to paid features, fraud, data exposure. Often High/Critical and **frequently unique** (low duplicate rate).

## Fix
Enforce all invariants server-side, validate state transitions, idempotency keys, server-side pricing, atomic operations.

## References
- [PortSwigger business logic](https://portswigger.net/web-security/logic-flaws)
