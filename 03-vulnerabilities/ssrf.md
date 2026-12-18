# 🛰️ Server-Side Request Forgery (SSRF)

**Folded into A01 Broken Access Control in OWASP 2025.** High value: often reaches cloud metadata and internal services.

## What it is
The server makes an HTTP(S) (or other protocol) request to a destination you control.

## Where to look
Anything that takes a URL or fetches remote content: webhooks, "import from URL", avatar-by-URL, link preview/unfurling, PDF/screenshot generators, HTML-to-PDF, image proxies, SSO metadata URLs, XML parsers (→ [XXE](xxe.md)), file upload via URL, `?url=`, `?next=`, `?dest=`, `?feed=`, analytics callbacks, document converters.

## How to test
1. Point it at a **collaborator/interactsh** host; watch for DNS + HTTP callbacks:
   ```bash
   interactsh-client   # gives you a unique callback domain
   ```
2. If it fetches, try internal targets to prove reach:
   - `http://127.0.0.1:PORT/`, `http://localhost/`, `http://[::1]/`
   - Cloud metadata (prove reachability, read the *least* sensitive endpoint):
     - AWS IMDS: `http://169.254.169.254/latest/meta-data/` (IMDSv2 needs a token header)
     - GCP: `http://metadata.google.internal/computeMetadata/v1/` (`Metadata-Flavor: Google`)
     - Azure: `http://169.254.169.254/metadata/instance?api-version=2021-02-01` (`Metadata: true`)
   - Internal services: `http://169.254.169.254`, k8s API `https://10.x.x.x:6443`, Redis/Elastic on internal IPs
3. **Blind SSRF**: only callbacks, no response. Still valuable — show internal reachability, or escalate via gopher/redis/known internal apps.

## Bypasses for filters
- Alternate IP encodings: `2130706433` (decimal), `0x7f000001`, `017700000001` (octal), `127.1`, `0`, `[::1]`, `[::ffff:127.0.0.1]`
- DNS rebinding (TTL 0 record flipping public→private), `localtest.me`-style wildcard DNS
- Redirect-based: your server 302s to `169.254.169.254`
- Enclosed alphanumerics / Unicode dots, `@` tricks: `http://expected.com@attacker.com`, `http://attacker.com#expected.com`
- Protocol smuggling: `gopher://` (craft raw TCP to Redis/SMTP/HTTP), `dict://`, `file://` (→ LFI), `ftp://`
- Parser differentials between the validator and the fetcher

## Impact
Read cloud credentials (→ account compromise), hit internal admin panels, port-scan internal network, interact with internal APIs, exfiltrate data, sometimes RCE. **Don't exfiltrate real credentials unless the program allows it** — showing you can reach the metadata token endpoint is usually enough.

## Fix
Allow-list destinations, resolve+validate the IP and re-check after redirects, block link-local/private ranges, drop non-HTTP schemes, enforce IMDSv2, isolate fetchers on egress-restricted networks, no raw responses back to the user.

## References
- [PortSwigger SSRF](https://portswigger.net/web-security/ssrf)
- [PayloadsAllTheThings SSRF](https://github.com/swisskyrepo/PayloadsAllTheThings/tree/master/Server%20Side%20Request%20Forgery)
- Tools: interactsh, [SSRFmap](https://github.com/swisskyrepo/SSRFmap), Burp Collaborator
