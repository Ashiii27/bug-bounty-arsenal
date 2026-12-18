# 🛣️ Learning Roadmap: Zero → First Bounty

This is a realistic path. Most people take **3–9 months** to their first valid paid bug. Don't skip the fundamentals: they're what let you find bugs that scanners and AI tools miss.

## Phase 0: Foundations (2–6 weeks)

| Topic | What to know | Free resource |
|---|---|---|
| Networking | TCP/IP, DNS, HTTP/1.1 vs HTTP/2, TLS, proxies, CDNs | [Cloudflare Learning Center](https://www.cloudflare.com/learning/) |
| HTTP deeply | Methods, headers, cookies & attributes, status codes, caching, CORS | [MDN HTTP docs](https://developer.mozilla.org/en-US/docs/Web/HTTP) |
| Linux & shell | Navigation, pipes, grep/sed/awk/jq, bash scripting | [OverTheWire Bandit](https://overthewire.org/wargames/bandit/) |
| Web dev basics | HTML, JS (DOM, fetch, promises), one backend (Node/Python/PHP), SQL | [The Odin Project](https://www.theodinproject.com/) |
| Browser security model | Same-Origin Policy, cookies, SameSite, CSP, iframes, postMessage | [web.dev Security](https://web.dev/explore/secure) |
| Auth concepts | Sessions vs tokens, JWT, OAuth 2.0/OIDC, SAML at a high level | [oauth.net](https://oauth.net/2/) |

> 💡 **Build a small app** (login, profile, file upload, API) in any framework. Then break it. Nothing teaches access control bugs faster.

## Phase 1: Core web vulnerabilities (1–3 months)

Do the **[PortSwigger Web Security Academy](https://portswigger.net/web-security)** — all Apprentice + Practitioner labs. It's free and the best resource on the planet. Order:

1. Access control & IDOR → Authentication → Business logic
2. XSS (reflected, stored, DOM) → CSRF → CORS → Clickjacking
3. SQL injection → SSRF → Path traversal → OS command injection → XXE → File upload
4. SSTI → Insecure deserialization → JWT → OAuth → Web cache poisoning/deception
5. HTTP request smuggling → Race conditions → Prototype pollution → GraphQL → LLM attacks

Read the matching pages in [`03-vulnerabilities/`](../03-vulnerabilities/README.md) alongside each topic.

## Phase 2: Tooling & recon (2–4 weeks, overlapping)

- Get fluent with **Burp Suite** (or Caido): Proxy, Repeater, Intruder, Comparer, Logger, extensions. See [05-tools/burp-suite.md](../05-tools/burp-suite.md).
- Run [`scripts/install.sh`](../scripts/install.sh) and learn each recon tool *manually* before automating.
- Work through [02-recon](../02-recon/README.md).

## Phase 3: Practice on real-ish targets (1–2 months)

- Read **50+ disclosed reports** on [HackerOne Hacktivity](https://hackerone.com/hacktivity) for bug classes you just learned. Ask: *how did they find it? what was the impact?*
- Hunt on **VDPs** (no money, less competition, real apps) to build a track record and reputation.
- Do CTF-style web challenges: [HackerOne CTF (Hacker101)](https://ctf.hacker101.com/), [Bugcrowd University](https://www.bugcrowd.com/hackers/bugcrowd-university/), [PentesterLab](https://pentesterlab.com/).

## Phase 4: First paid program (ongoing)

1. Pick **one** program with a **wide scope** and a **good response-time** record ([target-selection.md](../01-methodology/target-selection.md)).
2. Spend **2–4 weeks** on it. Map every feature. Read its docs, changelog, and JS.
3. Focus on **access control, IDOR, business logic, and auth flows**: highest signal for beginners, hardest to automate.
4. Write a clean report with the [template](../templates/report-template.md).

## Phase 5: Specialize (6+ months in)

Pick 1–2 areas and go deep (that's where the big payouts are in 2026):

- **API & authorization** at scale → [api-security.md](../04-specialized/api-security.md)
- **AI / LLM apps & agents** (fastest-growing category) → [ai-llm-security.md](../04-specialized/ai-llm-security.md)
- **Cloud misconfig** → [cloud-security.md](../04-specialized/cloud-security.md)
- **Mobile** → [Android](../04-specialized/mobile-android.md) / [iOS](../04-specialized/mobile-ios.md)
- **Web3** (huge bounties, steep curve) → [web3-smart-contracts.md](../04-specialized/web3-smart-contracts.md)
- **Source code review / 0-day in open source** → [source-code-review.md](../04-specialized/source-code-review.md)
- **Client-side deep dives** (postMessage, DOM, browser quirks)

## Weekly study template

| Day | Focus (1–3 h) |
|---|---|
| Mon | One vuln class: theory + 3 labs |
| Tue | Read 5 disclosed reports on that class |
| Wed | Hunt: apply it to your current target |
| Thu | Recon / JS analysis on your target |
| Fri | Hunt |
| Sat | Long hunting session (3–5 h) |
| Sun | Rest, review notes, write up anything you found |
