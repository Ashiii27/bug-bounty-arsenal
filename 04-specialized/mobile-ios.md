# 🍎 iOS App Security

Harder to set up than Android (needs a jailbroken device for deep dynamic work), but less competition.

## Setup
- Jailbroken iPhone (for full dynamic analysis) or a non-jailbroken device for network/API testing.
- Tools: [Frida](https://frida.re/), [objection](https://github.com/sensepost/objection), [MobSF](https://github.com/MobSF/Mobile-Security-Framework-MobSF), `class-dump`, Hopper/Ghidra, [frida-ios-dump](https://github.com/AloneMonkey/frida-ios-dump) to get a decrypted IPA.
- Proxy via Burp/Caido; install CA profile; bypass pinning with objection/Frida.

## Static
- Decrypt the IPA, inspect the `.app` bundle: `Info.plist` (URL schemes, ATS exceptions `NSAppTransportSecurity`), embedded provisioning, `strings` on the binary for endpoints/keys.
- `class-dump` / Ghidra for Objective-C/Swift method names and logic.
- MobSF for an automated pass; search for secrets.

## Dynamic
- **Keychain & storage**: dump Keychain items, check `NSUserDefaults`, plist, Core Data, Caches for tokens/PII in cleartext (objection: `ios keychain dump`).
- **URL schemes / Universal Links**: trigger `app://`/custom schemes with crafted params → open internal screens, inject into `WKWebView`, token theft.
- **WKWebView / UIWebView**: JS bridges (`WKScriptMessageHandler`), `file://` access, loading untrusted content.
- **Pinning bypass** then test the backend API (the main source of bounties) with the [API guide](api-security.md).
- Runtime manipulation with Frida (bypass jailbreak detection, flip client-side checks).

## OWASP MASVS / MASTG
Use the [OWASP MAS](https://mas.owasp.org/) checklist (same project covers iOS & Android).

## Common findings
Backend IDOR/BOLA (most common), secrets in the binary/plist, insecure Keychain/storage of sensitive data, URL-scheme/Universal-Link abuse, WKWebView JS bridge issues, missing pinning → MITM, jailbreak-detection bypass (usually low alone).

## Fix
Server-side authz, Keychain with proper protection classes, no secrets in the bundle, validate URL schemes/universal links, harden WebViews, ATS enforced, pinning.
