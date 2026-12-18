# 🔓 Broken Access Control & IDOR

**#1 on OWASP Top 10:2025 and the most consistently paid bug class in bug bounty.** Hard to automate, so it stays valuable in the AI era.

## What it is
The server doesn't properly check whether *this user* may perform *this action* on *this object*.
- **IDOR / BOLA**: access another user's object by changing an ID (horizontal)
- **BFLA**: call a function above your role (vertical), e.g. user → admin endpoint
- **Cross-tenant**: member of org A reads/modifies org B data (multi-tenant SaaS)

## Where to look
- Any request with an identifier: path (`/api/invoices/1234`), query (`?user_id=`), body (`{"orgId":...}`), headers, cookies
- Export/download/print endpoints, attachments, signed URLs
- Admin/internal endpoints found in JS
- Invites, sharing, team management, role changes
- Old API versions, mobile APIs, GraphQL nodes (`node(id:)`)
- Webhooks/integrations config, billing, audit logs

## How to test
1. Create **two accounts** (A = attacker, B = victim). Ideally in **two different orgs** plus two roles inside one org (admin/member).
2. As B, create objects. Note their IDs.
3. As A, replay B's requests with A's session (Burp: **Autorize** or **AuthMatrix** extensions automate this; Caido has similar workflows).
4. Test **every verb**: GET, PUT/PATCH, DELETE, POST to sub-resources (`/invoices/B_ID/share`).
5. Test **without auth** at all.

### Tricks
| Trick | Example |
|---|---|
| Wrap ID in array/object | `{"id":[1234]}`, `{"id":{"id":1234}}` |
| Parameter pollution | `?id=MINE&id=VICTIM` |
| Change content type | JSON ↔ form ↔ XML |
| Add the ID where none exists | Endpoint uses session user, but accepts `user_id` if supplied |
| Version downgrade | `/api/v3/users/me` → `/api/v1/users/123` |
| Path tricks | `/users/123` → `/users/me/../123`, `/users/123.json`, `/users/123%20` |
| ID sources for UUIDs | UUIDs leak in other responses, emails, shared links, public profiles, websocket messages, GraphQL |
| Wildcards | `user_id=*`, `%`, empty value, `0`, `-1` |
| Static files | `/files/<victim-file-id>` served without auth |
| Remove-then-access | Remove user from org → does their old token still work? |

## Impact
State exactly **what data** and **how many users** are affected, and whether IDs are enumerable (sequential IDs = mass impact). Read/modify/delete PII, invoices, messages → High/Critical.

## Fix
Enforce object-level authorization server-side on every request (policy engine / centralized checks), deny by default, scope queries by tenant/user, don't rely on unguessable IDs.

## References
- [PortSwigger: Access control](https://portswigger.net/web-security/access-control)
- [OWASP API1:2023 BOLA](https://owasp.org/API-Security/editions/2023/en/0xa1-broken-object-level-authorization/)
- Burp extensions: Autorize, AuthMatrix, Auth Analyzer
