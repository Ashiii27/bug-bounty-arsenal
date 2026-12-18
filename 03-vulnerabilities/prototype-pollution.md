# 🧬 Prototype Pollution (JS)

## What it is
Injecting properties into `Object.prototype` in JavaScript, affecting all objects → DoS, property injection, XSS, sometimes RCE (server-side Node).

## Where to look
- **Client-side**: URL params/hash merged into objects, `JSON.parse` + deep merge, libraries like old lodash `merge`, jQuery `$.extend(true,...)`, query-string parsers.
- **Server-side (Node)**: body parsers doing recursive merge, config loaders, template engines.

## How to test
### Client
Add to URL and watch for a polluted prototype:
```
?__proto__[test]=polluted
?constructor[prototype][test]=polluted
#__proto__[test]=polluted
```
In DevTools console after loading: `Object.prototype.test` → `"polluted"`. Then find a **gadget**: a sink that reads an undefined property you can now control (e.g. a template option, `innerHTML` config, script src) → escalate to DOM XSS. Burp **DOM Invader** has a prototype-pollution mode that finds sources and gadgets automatically.

### Server
Send JSON with `__proto__`:
```json
{"__proto__":{"isAdmin":true}}
{"constructor":{"prototype":{"polluted":"yes"}}}
```
Look for behavior change (auth flags, status-code gadgets, spawned process args → RCE research).

## Impact
Client: DOM XSS, bypass of client checks. Server: privilege escalation, RCE via gadget chains, DoS. Medium–Critical.

## Fix
`Object.freeze(Object.prototype)`, null-prototype objects, block `__proto__`/`constructor`/`prototype` keys, use `Map`, patched libraries, schema validation.

## References
- [PortSwigger prototype pollution](https://portswigger.net/web-security/prototype-pollution)
