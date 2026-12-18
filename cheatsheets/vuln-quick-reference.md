# 🧾 Vulnerability Quick Reference

First-move probes per class. Full guides in [`03-vulnerabilities/`](../03-vulnerabilities/README.md). Keep it in scope & benign.

| Class | First probe | Confirm / escalate |
|---|---|---|
| IDOR/BOLA | Swap object IDs across 2 accounts/orgs, all verbs | Read/modify other's data; sequential IDs = mass |
| BFLA | Call admin endpoints as low-priv; method swap | Perform privileged action |
| Mass assignment | Send back all GET fields in PUT incl. `role`,`isAdmin` | Privilege/price change |
| XSS | Canary `zx9q'"<>`; find context | `alert(document.domain)`; steal token → ATO |
| DOM XSS | DOM Invader; `#__proto__`, hash/postMessage sinks | sink → JS exec |
| SQLi | `'` → error/diff; `' AND '1'='1` | time-based `pg_sleep(5)`; sqlmap `-r` (no dump) |
| NoSQLi | `{"$ne":null}`, `[$gt]=` | auth bypass / blind regex |
| SSRF | URL param → interactsh callback | reach `169.254.169.254` (prove, don't exfil) |
| SSTI | `${7*7}` `{{7*7}}` `<%=7*7%>` | identify engine → minimal RCE proof |
| Cmd inj | `;sleep 5` `$(sleep 5)` `|nslookup $oob` | OOB/time proof, `id` |
| XXE | switch to `application/xml`; external entity | file read / OOB / SSRF |
| LFI/traversal | `../../etc/passwd`, `%2e%2e%2f`, `....//` | php filter read source; zip slip |
| Open redirect | `?next=//evil.com`, `@`, `\` | chain OAuth/SSRF |
| CORS | `Origin: evil.com` → ACAO + ACAC? | exfil data cross-origin |
| CSRF | remove token; `SameSite`? content-type? | state change on victim |
| JWT | `alg:none`; RS256→HS256; weak secret | forge `role`/`sub` → ATO |
| OAuth | tamper `redirect_uri`; missing `state` | code/token theft → ATO |
| Host header | `X-Forwarded-Host: evil` on reset | reset poisoning → ATO |
| Race | parallel (single-packet) | coupon/balance overrun, OTP bypass |
| Business logic | negative/zero/huge; skip steps | financial / free premium |
| Deserialization | detect format (rO0/O:/gASV/VIEWSTATE) | OOB gadget (no destructive) |
| Smuggling | Burp Smuggler timing probe | self-targeted proof |
| Cache poison | unkeyed `X-Forwarded-Host` reflected + cached | benign, self-targeted |
| File upload | SVG/HTML XSS, double ext, magic bytes | served on main origin? |
| Prototype pollution | `?__proto__[x]=1`; `{"__proto__":{...}}` | find gadget → XSS/RCE |
| Subdomain takeover | dangling CNAME fingerprint | claim with harmless proof |
| GraphQL | introspection / field suggestion | resolver IDOR, alias batching |
| LLM | system-prompt leak; indirect injection in ingested data | model action → exfil/XSS/SSRF |

## 403/401 bypass
`/admin/.` · `//admin` · `/%2e/admin` · `/admin;/` · `/admin..;/` · case change · `X-Original-URL` · method swap · direct origin IP · old API version

## Always
Benign PoC → minimal data → clear impact → clean report. Verify everything yourself.
