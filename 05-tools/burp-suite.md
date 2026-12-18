# 🟠 Burp Suite Setup & Extensions

Burp is the single most important tool. Community edition works to start; Pro adds the active scanner, unthrottled Intruder, and more.

## First-time setup
1. Set browser proxy to `127.0.0.1:8080` (use Burp's **embedded browser** to skip config, or FoxyProxy).
2. Install Burp's **CA certificate** (`http://burp` → CA cert) so HTTPS works.
3. Scope: **Target → Scope** → add your program's in-scope hosts; enable "show only in-scope" to keep history clean.
4. Set **Project options → Sessions** and a request **throttle** to respect rate limits.
5. Add your program header if required (e.g. `X-Bug-Bounty: ashiii27`) via **Proxy → Match & Replace** or an extension.

## Core tools
| Tool | Use |
|---|---|
| **Proxy** | Intercept & log all traffic; your history *is* your app map |
| **Repeater** | Manually tweak & resend single requests (your main hunting tool) |
| **Intruder** | Fuzz params/values (IDOR ID sweeps, wordlists) |
| **Comparer** | Diff responses (auth vs unauth, A vs B) |
| **Decoder/Inspector** | Encode/decode, inspect tokens |
| **Logger** | Full request log across tools |
| **Organizer** | Save interesting requests with notes |
| **Repeater → Send group in parallel** | Race conditions (single-packet attack) |

## Must-have extensions (BApp Store)
- **Autorize** / **AuthMatrix** / **Auth Analyzer** — access-control/IDOR automation (replay as another user)
- **Param Miner** — hidden params/headers, cache poisoning
- **HTTP Request Smuggler** — desync detection (James Kettle)
- **Turbo Intruder** — high-speed / race conditions (Python-scripted)
- **JWT Editor** — JWT attacks
- **Collaborator Everywhere** — inject OOB payloads passively
- **Backslash Powered Scanner** / **Active Scan++** — smarter active checks
- **DOM Invader** — built into Burp's browser; DOM XSS & prototype pollution
- **InQL** — GraphQL
- **SAML Raider** — SAML
- **Hackvertor** — tag-based encoding/transform
- **Logger++** — advanced logging/filtering
- **.NET Beautifier / JS Beautifier / Retire.js** — client-side
- **Content Type Converter** — JSON↔XML↔form switching
- **Upload Scanner** — file upload testing

## Workflow tips
- Browse the whole app manually first (authenticated) — that populates history/sitemap.
- Right-click → "Send to Repeater" liberally; keep tabs named.
- Use **Match & Replace** to auto-add auth headers or program identifiers.
- Save the project per target; export interesting items to your notes.
- Learn one extension at a time. Autorize + Param Miner alone find a lot.

## Learning
- [Burp documentation](https://portswigger.net/burp/documentation) · [Web Security Academy](https://portswigger.net/web-security) (labs use Burp)
