# 🚚 HTTP Request Smuggling / Desync

## What it is
Front-end and back-end disagree on where one request ends, so attacker bytes are prepended to another user's request. Advanced but high impact.

## Where to look
Anywhere a chain of proxies/CDN/load balancers sits in front of an origin (most large targets). HTTP/1.1 downgrades from HTTP/2 are a rich source.

## Classes
- **CL.TE / TE.CL / TE.TE**: Content-Length vs Transfer-Encoding disagreement (classic HTTP/1.1).
- **H2.CL / H2.TE**: HTTP/2 downgrade desync (front-end speaks H2, back-end H1).
- **CL.0 / client-side desync**: back-end ignores body.

## How to test (safely)
- Use **Burp Repeater** (HTTP/2 tab, "Content-Length" / "Transfer-Encoding" controls) and the **HTTP Request Smuggler** extension (James Kettle). It probes timing-based without poisoning other users.
- Prefer **timing-based detection** and self-targeted proof. **Do not** poison the shared cache/queue of real users on a live program — demonstrate with your own requests or a benign canary, and note the potential.

## Impact
Bypass front-end access controls, poison responses to other users, credential/session capture, cache poisoning, WAF bypass. Often High/Critical.

## Fix
Use HTTP/2 end-to-end, reject ambiguous CL+TE, normalize at the edge, same server software front/back.

## References
- [PortSwigger request smuggling](https://portswigger.net/web-security/request-smuggling) · research by James Kettle (albinowax)
