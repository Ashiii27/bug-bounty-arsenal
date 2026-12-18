# 💉 Cross-Site Scripting (XSS)

## What it is
Attacker-controlled data is interpreted as JavaScript in a victim's browser.
- **Reflected**: payload in the request, echoed in the response
- **Stored**: saved and shown to other users (comments, names, filenames, tickets)
- **DOM-based**: client JS moves data from a *source* (`location.hash`, `postMessage`, `localStorage`) to a *sink* (`innerHTML`, `eval`, `document.write`, `setAttribute('href')`, jQuery `$()`)
- **Blind**: fires in an admin panel/support tool you can't see (use an XSS callback service)

## Where to look
Search boxes, error messages, profile fields, filenames, markdown/rich-text editors, SVG uploads, email templates, PDF generators, support tickets, URL fragments, JSON endpoints served as `text/html`, third-party widgets.

## How to test
1. Inject a **unique canary** (e.g. `zx9q'"<>`) and find where it reflects (Burp search / DevTools).
2. Identify the **context**: HTML body, attribute (quoted/unquoted), JS string, JS template literal, URL, CSS.
3. Check which characters survive encoding.
4. Build a context-specific payload. Examples:
   - HTML body: `<img src=x onerror=alert(document.domain)>`
   - Attribute breakout: `" autofocus onfocus=alert(document.domain) x="`
   - JS string: `'-alert(document.domain)-'` or `</script><svg onload=alert(1)>`
   - `href` context: `javascript:alert(document.domain)`
5. Use `alert(document.domain)` (or `print()`) to prove *which origin* executes.

### DOM XSS
- Burp's built-in browser **DOM Invader** finds sources/sinks and postMessage issues automatically.
- Look for frameworks' escape hatches: React `dangerouslySetInnerHTML`, Vue `v-html`, Angular `bypassSecurityTrust*`, `[innerHTML]`.

### Blind XSS
Put callback payloads in fields read by staff (support forms, user-agent, names in admin dashboards). Self-host [xsshunter](https://github.com/trufflesecurity/xsshunter) or use a callback service you control.

## Bypasses (summary)
- WAF: event handler variety (`onpointerenter`, `ontoggle` with `<details open>`), case/whitespace tricks, HTML entity/URL encoding in the right context, less common tags (`<svg>`, `<math>`)
- CSP: look for `unsafe-inline`, allowed CDNs with JSONP/AngularJS gadgets, `base-uri` missing, `script-src 'self'` + upload of JS files. Check with [CSP Evaluator](https://csp-evaluator.withgoogle.com/)
- Sanitizer bypasses: mutation XSS (mXSS) against outdated DOMPurify, nested parser differentials
- Full lists: [PortSwigger XSS cheat sheet](https://portswigger.net/web-security/cross-site-scripting/cheat-sheet)

## Escalating impact
Self-XSS and `alert()` alone often get low payouts. Show what an attacker gains:
- Steal CSRF token → change email → **account takeover**
- Read sensitive page data via `fetch()` (same-origin)
- Act as an admin (blind XSS in admin panel)
- Stored XSS that's **wormable** or hits many users
- Cookies only matter if not `HttpOnly`

## Fix
Context-aware output encoding, framework auto-escaping, sanitize rich HTML with an up-to-date DOMPurify, strict CSP (nonces/hashes, `strict-dynamic`), Trusted Types, serve uploads from a sandbox domain.

## References
- [PortSwigger XSS](https://portswigger.net/web-security/cross-site-scripting)
- [PayloadsAllTheThings: XSS](https://github.com/swisskyrepo/PayloadsAllTheThings/tree/master/XSS%20Injection)
- Tools: Burp DOM Invader, [dalfox](https://github.com/hahwul/dalfox), [kxss](https://github.com/Emoe/kxss)
