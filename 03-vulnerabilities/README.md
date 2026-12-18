# 🐛 Vulnerability Index

Every page follows: **What it is → Where to look → How to test → Bypasses → Impact → Fix → References.**

> Payload lists change constantly: for full lists use [PayloadsAllTheThings](https://github.com/swisskyrepo/PayloadsAllTheThings), [HackTricks](https://book.hacktricks.wiki) and the [PortSwigger cheat sheets](https://portswigger.net/web-security/all-topics). These pages focus on **how to think and test**.

## Mapped to OWASP Top 10:2025

| OWASP 2025 | Pages |
|---|---|
| **A01 Broken Access Control** (now includes SSRF) | [IDOR & access control](access-control-idor.md) · [SSRF](ssrf.md) · [CORS](cors.md) · [CSRF](csrf.md) · [Open redirect](open-redirect.md) · [Path traversal / LFI](path-traversal-lfi.md) |
| **A02 Security Misconfiguration** | [Info disclosure & misconfig](info-disclosure-misconfig.md) · [Host header](host-header.md) · [Subdomain takeover](subdomain-takeover.md) · [Clickjacking](clickjacking.md) · [XXE](xxe.md) |
| **A03 Software Supply Chain Failures** | [Supply chain & CI/CD](../04-specialized/supply-chain-cicd.md) |
| **A04 Cryptographic Failures** | [JWT](jwt.md) · [Authentication](authentication.md) (token entropy) |
| **A05 Injection** | [XSS](xss.md) · [SQLi & NoSQLi](sqli-nosqli.md) · [SSTI](ssti.md) · [Command injection](command-injection.md) · [CRLF](crlf-injection.md) · [Prototype pollution](prototype-pollution.md) |
| **A06 Insecure Design** | [Business logic](business-logic.md) · [Race conditions](race-conditions.md) · [File upload](file-upload.md) |
| **A07 Authentication Failures** | [Authentication & 2FA](authentication.md) · [OAuth / OIDC / SAML](oauth-oidc-saml.md) · [Account takeover chains](account-takeover.md) |
| **A08 Software or Data Integrity Failures** | [Insecure deserialization](deserialization.md) · [Cache poisoning & deception](cache-poisoning-deception.md) |
| **A09 Logging & Alerting Failures** | Rarely bountied alone: mention as context |
| **A10 Mishandling of Exceptional Conditions** | [Error handling & fail-open](error-handling-fail-open.md) |

## Also covered
- [HTTP request smuggling / desync](request-smuggling.md)
- [WebSockets](websockets.md)
- [postMessage & DOM-based bugs](postmessage-dom.md)
- API-specific (BOLA, BFLA, mass assignment) → [api-security.md](../04-specialized/api-security.md)
- GraphQL → [graphql.md](../04-specialized/graphql.md)
- LLM / prompt injection → [ai-llm-security.md](../04-specialized/ai-llm-security.md)

## Typical severity (varies by program & impact)

| Usually Critical/High | Usually Medium | Usually Low / often excluded |
|---|---|---|
| RCE, SQLi with data access, auth bypass, ATO (no interaction), SSRF to cloud creds, mass IDOR on PII, cross-tenant access, payment bypass | Stored XSS, IDOR on non-sensitive data, CSRF on important actions, ATO needing heavy interaction | Self-XSS, missing headers, clickjacking on non-sensitive pages, rate limiting, logout CSRF, open redirect alone, version disclosure |
