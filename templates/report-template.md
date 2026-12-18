# [Severity] <Vulnerability> in <feature> at <endpoint> → <concise impact>

<!-- Example: [High] IDOR in invoice export lets any user read other tenants' invoices (PII) -->

## Summary
<2–3 sentences: what the bug is, where it lives, and what an attacker achieves.>

## Severity
- **Rating:** Critical / High / Medium / Low
- **CVSS 4.0:** `CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N` (score: X.X)
- **Rationale:** <one line on why — data sensitivity, # users, prerequisites.>

## Affected asset (in scope)
- **URL / endpoint:** `https://...`
- **Parameter / field:** `...`
- **Component / role:** `...`
- Confirmed in scope per the program policy.

## Prerequisites
- Authentication: <none / low-priv user / etc.>
- User interaction: <none / one click / etc.>
- Other conditions: <...>

## Steps to Reproduce
1. <Step one>
2. <Step two>
3. <...>

### Request (attacker)
```http
GET /api/v1/invoices/1337 HTTP/2
Host: app.example.com
Authorization: Bearer <attacker_token>
```

### Response (shows victim data)
```http
HTTP/2 200 OK
Content-Type: application/json

{"id":1337,"owner":"victim@...","amount":...}
```

## Proof of Concept
- Accounts used: Attacker = `userA (id 501)`, Victim = `userB (id 502)` — both my own test accounts.
- <Screenshots / short video link.>
- Data accessed: minimal, to prove impact only. Any incidental PII was not retained/redacted here.

## Impact
<Concrete: what data/actions, how many users, business consequence. Tie to the chain if applicable.>

## Remediation
<Specific, actionable fix — e.g. enforce object-level authorization scoped to the authenticated user's tenant on this endpoint; deny by default.>

## References
- <OWASP / PortSwigger links relevant to the class.>

---
*Reported by @Ashiii27. Tested only in-scope assets, using my own accounts, within the program's rules and rate limits.*
