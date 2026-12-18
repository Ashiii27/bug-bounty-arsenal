# 🖥️ Thick Client, Desktop & Electron Apps

Less-tested surface; often in scope for programs that ship desktop software.

## Electron apps
Electron = Chromium + Node. Bugs often turn XSS into RCE.
- **Get the source**: unpack `app.asar` (`npx asar extract app.asar out/`), read JS. Often minimal obfuscation.
- **Dangerous config**: `nodeIntegration: true` + renderer XSS → Node RCE; `contextIsolation: false`; `webSecurity: false`; `sandbox: false`; exposed `ipcRenderer`/preload APIs.
- **IPC abuse**: untrusted renderer → main process IPC that performs privileged ops (file write, shell, `shell.openExternal` → command execution via protocol).
- **Protocol handlers / deep links** that reach dangerous functions.
- **Outdated Electron/Chromium** with known RCE.
- Tools: [Electronegativity](https://github.com/doyensec/electronegativity).

## Browser extensions
- Read `manifest.json`: `permissions`, `host_permissions`, `content_scripts`, `externally_connectable`.
- Message passing between content script ↔ background ↔ page: can a web page send privileged messages?
- `chrome.tabs`/`cookies`/`webRequest` misuse, injected scripts, `innerHTML` sinks → universal XSS.
- Secrets in the extension, overly broad host permissions.

## Native desktop / thick clients
- **Traffic**: proxy with Burp (set system proxy / use proxifier); handle pinning.
- **Local attack surface**: insecure IPC, named pipes, local services/ports, registry, file permissions, DLL/dylib hijacking, auto-update integrity (unsigned/http updates → RCE).
- **Secrets & storage**: hardcoded keys, plaintext creds, insecure config.
- Tools: Wireshark, Frida, Ghidra/IDA, Process Monitor, strings.

## Impact
RCE (Electron/IPC/update), local privilege escalation, data theft. Backend API bugs reachable via the client count too.

## Fix
`contextIsolation: true` + `sandbox: true` + `nodeIntegration: false`, validate IPC, signed HTTPS auto-update, least-permission extensions, no secrets in client, secure local file/IPC permissions.
