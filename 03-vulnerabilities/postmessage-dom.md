# 📨 postMessage & DOM-Based Bugs

## postMessage
Cross-window messaging (`window.postMessage`) is a common client-side bug source.

### Tests
- Find listeners: DevTools → search JS for `addEventListener("message"` / `onmessage`. Burp **DOM Invader** auto-detects.
- **Missing/weak origin check**: handler acts on `event.data` without verifying `event.origin` (or uses `indexOf`/`startsWith` that you can satisfy with `evil-target.com`).
- **Dangerous sink**: `event.data` flows to `innerHTML`, `eval`, `location`, `document.write`, token storage → DOM XSS or data theft.
- Exploit: host a page that `iframe`s the target and posts a crafted message.

## DOM XSS sources → sinks
| Sources | Sinks |
|---|---|
| `location.{hash,search,href}`, `document.referrer`, `postMessage`, `localStorage`, `sessionStorage`, `document.cookie`, `window.name` | `innerHTML`, `outerHTML`, `document.write`, `eval`, `setTimeout(str)`, `Function`, `location`, jQuery `$()/html()`, `insertAdjacentHTML`, `srcdoc` |

## Other DOM bugs
- **DOM clobbering**: inject named HTML elements that overwrite JS variables/globals used in logic.
- **DOM-based open redirect / cookie manipulation / link manipulation**.

## Impact
DOM XSS, cross-origin data theft, redirect. Depends on sink & origin of execution.

## Fix
Always validate `event.origin` with exact match, avoid dangerous sinks, use `textContent`, Trusted Types, framework escaping.

## References
- [PortSwigger DOM XSS](https://portswigger.net/web-security/cross-site-scripting/dom-based) · [DOM Invader](https://portswigger.net/burp/documentation/desktop/tools/dom-invader)
