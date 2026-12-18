# 🗄️ SQL & NoSQL Injection

## What it is
Untrusted input alters a database query. Still appears in bounties via ORMs misused, raw queries, reporting/search features, and legacy endpoints.

## Where to look
Search, filters, sort/order params (`ORDER BY` is often unparameterizable), `LIMIT`, report generators, login forms, JSON bodies, headers (`X-Forwarded-For` logged into DB), GraphQL resolvers, old endpoints.

## How to test (safely)
1. Add a canary that would break syntax: `'`, `"`, `)`, `` ` ``. Watch for 500s, different responses, SQL errors.
2. Confirm with logic: `' AND '1'='1` vs `' AND '1'='2` (boolean-based).
3. Confirm without data theft: use **time-based** proof only (`'; SELECT pg_sleep(5)--`) to show injection, then **stop**. You don't need to dump data to prove impact.
4. Let **sqlmap** confirm/exploit *within scope and rate limits*, pointed at a request file:
   ```bash
   sqlmap -r request.txt --batch --risk=2 --level=3 --delay=1 --threads=2 \
          --technique=BT --dbs --fresh-queries
   ```
   Use `--proxy` through Burp to log everything. Do **not** run `--dump` of real user tables; prove with `--current-user`, `--current-db`, `--hostname`.

## NoSQL (MongoDB etc.)
- Operator injection in JSON: `{"user":"admin","pass":{"$ne":null}}`, `{"$gt":""}`, `{"$regex":"^a"}`
- In query strings (some parsers): `user[$ne]=x&pass[$ne]=y`
- Auth bypass and blind boolean/regex extraction are the common wins.

## Bypasses
- WAF: inline comments `/**/`, case, encoding, `UNION` alternatives, scientific notation, overlong UTF-8. See [PayloadsAllTheThings SQLi](https://github.com/swisskyrepo/PayloadsAllTheThings/tree/master/SQL%20Injection).
- Second-order: input stored, then used unsafely in a later query (test stored values).

## Impact
Data read (PII, creds), auth bypass, data modification, sometimes RCE (`xp_cmdshell`, `COPY ... PROGRAM`, UDF, file write). Show the *minimum* needed.

## Fix
Parameterized queries / prepared statements, allow-list for identifiers (sort columns), least-privilege DB user, ORM used correctly, WAF as defense-in-depth only.

## References
- [PortSwigger SQLi](https://portswigger.net/web-security/sql-injection) · [NoSQL injection](https://portswigger.net/web-security/nosql-injection)
