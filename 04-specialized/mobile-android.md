# 🤖 Android App Security

## Setup
- Rooted device or emulator (Genymotion / Android Studio AVD), [Frida](https://frida.re/), [objection](https://github.com/sensepost/objection), [MobSF](https://github.com/MobSF/Mobile-Security-Framework-MobSF).
- Proxy traffic through Burp/Caido: install CA cert; bypass **certificate pinning** with objection/Frida scripts.
- Get the APK: from the device, or app stores via APKPure/APKMirror (verify it's the target's official app).

## Static analysis
```bash
# Decompile
apktool d app.apk -o app_src
jadx -d out app.apk          # Java/Kotlin source
# Automated
mobsf        # upload APK for a full report
```
Look for:
- **Secrets**: API keys, tokens, endpoints in `strings.xml`, `BuildConfig`, code, assets, `res/raw`. (`trufflehog filesystem out/`)
- **`AndroidManifest.xml`**: exported `activity`/`service`/`receiver`/`provider` (`android:exported="true"`), deep links, `debuggable`, `allowBackup`, custom permissions.
- **`network_security_config.xml`**: cleartext allowed, trust-anchors.
- Hardcoded crypto keys, insecure storage paths, firebase URLs.

## Dynamic analysis
- **Exported components**: launch them with crafted intents (`adb shell am start ...`) → access without auth, intent redirection, parameter injection.
- **Deep links / app links**: `adb shell am start -a android.intent.action.VIEW -d "app://..."` → open internal screens, inject into WebViews, steal tokens via malicious links.
- **WebView** issues: `setJavaScriptEnabled(true)` + `addJavascriptInterface` → RCE/bridge abuse; `file://` access; loading attacker URLs.
- **Insecure storage**: inspect `/data/data/<pkg>/` (shared prefs, SQLite, files) for tokens/PII in cleartext.
- **Backend API**: the real prize — proxy the app and test the API with the [API guide](api-security.md) (IDOR/BOLA, auth, mass assignment). Most Android bounties are actually API/IDOR bugs found via the app.
- **Pinning bypass** then re-test everything above.

## OWASP MASVS / MASTG
Follow the [OWASP Mobile Application Security](https://mas.owasp.org/) standard & testing guide for a structured checklist.

## Common bounty findings
Hardcoded secrets with real access, IDOR in the backend API, exported component abuse, deep-link token theft, WebView XSS/bridge, insecure data storage of sensitive data, pinning absent → MITM.

## Fix
Server-side authz (never trust the client), no secrets in the app, `exported=false` or protected, validate deep links, harden WebView, encrypted storage (Keystore), pinning, obfuscation as defense-in-depth.
