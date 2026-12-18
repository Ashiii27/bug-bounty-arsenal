# 🔌 WebSocket Security

## Where to look
Real-time features: chat, notifications, collaborative editing, live dashboards, trading, multiplayer. Endpoints `ws://` / `wss://`.

## Tests
- **Cross-Site WebSocket Hijacking (CSWSH)**: does the handshake rely only on cookies with no CSRF token / `Origin` check? If so, a malicious page can open a socket as the victim and read/send messages. Check the `Origin` header is validated server-side.
- **AuthZ on messages**: are per-message actions access-controlled, or only the handshake? Try IDOR within messages (`{"action":"read","chatId":<victim>}`).
- **Injection**: message content flowing to sinks → XSS (rendered in another user's client), SQLi, command injection on the server.
- **Message tampering / replay**, missing rate limits, lack of input validation.
- Intercept & edit with Burp's **WebSockets history / Repeater**.

## Impact
Cross-user data access/ATO (CSWSH), stored XSS via messages, server-side injection. Medium–Critical.

## Fix
Validate `Origin`, use CSRF tokens on handshake, authorize every message, validate/encode message data, rate limit.

## References
- [PortSwigger WebSockets](https://portswigger.net/web-security/websockets)
