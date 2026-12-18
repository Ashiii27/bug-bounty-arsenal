# 🔵 Caido

[Caido](https://caido.io) is a modern, lightweight web proxy (Rust) that many hunters use instead of, or alongside, Burp. Clean UI, fast, scriptable, good free tier.

## Setup
1. Install (desktop app or self-host on a VPS and use via browser — great for remote hunting).
2. Point your browser/FoxyProxy at Caido's proxy port; install its CA cert for HTTPS.
3. Set **scope/filters** to your program's hosts.
4. Add program headers via a **Match & Replace** rule if required.

## Key features
| Feature | Equivalent to |
|---|---|
| **Intercept / HTTP History** | Burp Proxy |
| **Replay** | Burp Repeater (collections of tabs) |
| **Automate** | Burp Intruder (fuzzing) |
| **Match & Replace** | Rules to rewrite requests (auth headers, identifiers) |
| **Workflows** | Visual request/response processing pipelines |
| **Findings** | Track issues as you go |
| **Plugins** | Community plugin ecosystem (authz testing, etc.) |
| **Projects** | Per-target isolation |

## Why hunters like it
- Fast and low memory on large histories.
- Self-hostable → run on a VPS, hunt from a browser anywhere.
- Scriptable workflows for custom logic.
- Active development, growing plugin store.

## Burp or Caido?
Use whichever you're faster in. Burp has the deeper extension ecosystem (smuggling, DOM Invader, SAML Raider); Caido is lighter and pleasant for day-to-day proxying and replay. Many run both and switch per task. Start with one, get fluent, then try the other.

## Learning
- [Caido docs](https://docs.caido.io/) · [Caido plugins](https://github.com/caido/plugin-packages)
