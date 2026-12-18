# 🗃️ Web Cache Poisoning & Deception

## Cache Poisoning
Get a harmful response **stored** in a shared cache and served to other users.

### Test
1. Find **unkeyed inputs** that influence the response but aren't part of the cache key: headers like `X-Forwarded-Host`, `X-Forwarded-Scheme`, `X-Host`, `X-Forwarded-For`, custom headers, some query params.
2. Use Burp **Param Miner** ("Guess headers", "Bulk scan: cache poisoning").
3. Inject a payload via the unkeyed input (e.g. `X-Forwarded-Host: evil.com` reflected into a script src) → confirm the poisoned response is **cached** (cache hit headers: `Age`, `X-Cache: hit`, `CF-Cache-Status`).
4. Keep PoC benign and self-targeted where possible; demonstrate cacheability, avoid harming real users on live programs.

### Impact
Stored XSS to all users of a page, redirect, DoS. High.

## Cache Deception
Trick the cache into storing a **victim's authenticated, sensitive** page under a cacheable URL you can then read.
- Append `/nonexistent.css`, `;.css`, `%0Anonexistent.js`, `?.css` to a sensitive endpoint; if the cache stores it by extension while the app ignores the suffix → victim's data cached publicly.
- Test with your own account first to understand caching rules.

### Impact
Exposure of other users' private responses. High.

## Fix
Include all response-affecting inputs in the cache key, don't reflect unkeyed headers, never cache authenticated/dynamic content, normalize URLs, set `Cache-Control: no-store` on sensitive pages.

## References
- [PortSwigger cache poisoning](https://portswigger.net/web-security/web-cache-poisoning) · [cache deception](https://portswigger.net/web-security/web-cache-deception)
