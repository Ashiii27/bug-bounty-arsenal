# 🌍 CORS Misconfiguration

## What it is
A permissive Cross-Origin Resource Sharing policy lets a malicious site read authenticated responses from the target.

## Where to look
APIs returning sensitive data, endpoints with `Access-Control-Allow-Origin` (ACAO) reflecting the request `Origin`, especially with `Access-Control-Allow-Credentials: true`.

## How to test
Send various `Origin` headers and inspect response ACAO/ACAC:
```
Origin: https://evil.com          → ACAO reflects evil.com + ACAC true?  🔴 critical
Origin: https://target.com.evil.com → prefix/suffix trust bug?
Origin: https://eviltarget.com     → substring match bug?
Origin: null                        → ACAO: null + ACAC true? (sandbox iframe sends null) 🔴
Origin: http://sub.target.com       → trusts all subdomains (chain with subdomain XSS/takeover)
```
Exploit: host JS on an allowed origin that `fetch`es the sensitive endpoint `with credentials` and exfiltrates the response.

## Impact
Cross-origin theft of user data / tokens (High) **only if** credentials are allowed and the data is sensitive. Reflected origin **without** credentials is usually low/informative.

## Fix
Strict allow-list of origins (exact match), never reflect arbitrary origins with credentials, never trust `null`, don't use `*` with credentials.

## References
- [PortSwigger CORS](https://portswigger.net/web-security/cors) · [CORScanner](https://github.com/chenjj/CORScanner) · [Corsy](https://github.com/s0md3v/Corsy)
