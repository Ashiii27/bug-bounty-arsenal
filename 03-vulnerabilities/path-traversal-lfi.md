# 🗂️ Path Traversal & Local File Inclusion

## What it is
Manipulating a file path parameter to read/write files outside the intended directory (LFI = include/execute them).

## Where to look
`?file=`, `?path=`, `?template=`, `?download=`, `?page=`, `?lang=`, `?doc=`, attachment/export endpoints, image loaders, theme/plugin loaders, log viewers, zip extraction ("zip slip").

## How to test
- `../../../../etc/passwd`, `..\..\..\windows\win.ini`
- Encoding: `%2e%2e%2f`, double `%252e%252e%252f`, `....//`, `..%c0%af`, UTF-8 overlong
- Null byte on legacy: `file=../../etc/passwd%00.png`
- Absolute path: `/etc/passwd`, `file:///etc/passwd`
- Prefix bypass if app prepends a dir: `....//`, start with the expected folder then traverse
- Prove with a benign/system file; don't exfiltrate secrets beyond proof.

### LFI → more
- PHP wrappers: `php://filter/convert.base64-encode/resource=index.php` (read source), `data://`, `expect://`
- Log poisoning / session file inclusion → RCE on classic PHP stacks
- **Zip slip**: upload an archive whose entries contain `../` to write outside extract dir

## Impact
Source code & config/secret disclosure, SSRF (via wrappers), RCE in some stacks, arbitrary file write (zip slip, upload path control).

## Fix
Resolve the canonical path and confirm it's inside the allowed base, allow-list filenames, never pass user input to file APIs directly, run with least privilege.

## References
- [PortSwigger path traversal](https://portswigger.net/web-security/file-path-traversal) · [file inclusion via LFI](https://book.hacktricks.wiki/en/pentesting-web/file-inclusion/index.html)
