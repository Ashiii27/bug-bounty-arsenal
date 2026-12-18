# 🧟 Insecure Deserialization

## What it is
Untrusted serialized data is deserialized into objects, enabling object/gadget-chain attacks → often RCE.

## Where to look
Cookies/tokens that look serialized, hidden form fields, caches, message queues, view state, API params. Fingerprints:
- **Java**: base64 starting `rO0` (`ac ed 00 05`), `Content-Type: application/x-java-serialized-object`
- **PHP**: `O:8:"User":...`, `a:2:{...}` in cookies/params
- **Python pickle**: `gASV`/`\x80\x04`, `.pkl`
- **.NET**: `ViewState` (`__VIEWSTATE`), `BinaryFormatter`
- **Ruby**: Marshal, YAML `--- !ruby/object`
- **Node**: `node-serialize` (`_$$ND_FUNC$$_`)

## How to test (carefully)
1. Identify the format (above).
2. Confirm it's deserialized server-side by tampering benignly (break it → error referencing a class).
3. Prove impact with **minimal, non-destructive** gadget (e.g. DNS callback / `sleep`), not a full shell on prod.
   - Java: `ysoserial` payloads (use OOB/`URLDNS` to prove without RCE where possible).
   - .NET: `ysoserial.net`. PHP: POP chains via `phpggc`. Python pickle: reduce to a DNS callback.
4. For ViewState: test MAC disabled / known machineKey (`blacklist3r`).

## Impact
Usually RCE (Critical). Also auth bypass, SSRF, file ops depending on gadgets.

## Fix
Don't deserialize untrusted data; use data-only formats (JSON) with strict schemas; sign+encrypt any serialized blobs; allow-list classes; keep libs patched.

## References
- [PortSwigger deserialization](https://portswigger.net/web-security/deserialization) · [ysoserial](https://github.com/frohoff/ysoserial) · [phpggc](https://github.com/ambionics/phpggc)
