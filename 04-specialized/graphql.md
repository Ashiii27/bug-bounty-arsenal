# 🔺 GraphQL Security

## Find it
`/graphql`, `/graphiql`, `/v1/graphql`, `/api/graphql`, `/query`, `/gql`, Altair/Playground. Look in JS for queries even when there's no console.

## Recon
- **Introspection**: query the schema.
  ```graphql
  {__schema{types{name fields{name}}}}
  ```
  If disabled, use **field suggestions** (error messages suggest valid fields) or tools like **clairvoyance** to reconstruct the schema; grep JS for queries/mutations.
- Tools: [graphw00f](https://github.com/dolevf/graphw00f) (fingerprint engine), [GraphQLmap](https://github.com/swisskyrepo/GraphQLmap), [InQL](https://github.com/doyensec/inql) (Burp), [graphql-cop](https://github.com/dolevf/graphql-cop).

## What to test
| Issue | Notes |
|---|---|
| **Authorization per field/node** | BOLA/BFLA at resolver level: `node(id:)`, fetch other users' objects, call admin mutations ([IDOR](../03-vulnerabilities/access-control-idor.md)) |
| **Introspection in prod** | Info disclosure; map hidden mutations (`deleteUser`, `impersonate`, `setRole`) |
| **Injection via args** | SQLi/NoSQLi/command injection flow through resolvers to backends |
| **Batching / aliasing attacks** | Send many aliased queries in one request to brute-force OTP/login, bypass rate limits |
| **DoS** | Deeply nested/circular queries, huge `first:`/`last:`, query cost; check depth/complexity limits |
| **IDOR via mutations** | `updateUser(id:VICTIM, ...)` |
| **Sensitive data in types** | Fields exposed that the UI never requests |
| **CSRF on GraphQL over GET / form content-type** | If it accepts `application/x-www-form-urlencoded` |

### Batching example (rate-limit / OTP bypass)
```graphql
mutation {
  a: verifyOtp(code:"0000") { ok }
  b: verifyOtp(code:"0001") { ok }
  c: verifyOtp(code:"0002") { ok }
}
```
Many engines process all aliases in one request → bypass per-request limits.

## Impact
AuthZ bypass / data exposure (High–Critical), rate-limit/OTP bypass, DoS.

## Fix
Disable introspection in prod, resolver-level authz, query depth/complexity/cost limits, disable aliasing abuse / cap batch size, validate args, persisted queries.

## References
- [HackTricks GraphQL](https://book.hacktricks.wiki/en/network-services-pentesting/pentesting-web/graphql.html)
