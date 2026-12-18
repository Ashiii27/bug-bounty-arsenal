# 📤 File Upload Vulnerabilities

## Where to look
Avatars, document/image uploads, import features, attachments, profile backgrounds, CSV/XLSX import, "upload from URL" (→ [SSRF](ssrf.md)).

## What to test
| Goal | Technique |
|---|---|
| **Stored XSS** | Upload SVG with `<script>`, HTML file, or filename with payload; served inline on main origin? |
| **XXE** | Malicious SVG/DOCX/XLSX ([xxe.md](xxe.md)) |
| **RCE** | Upload server-executable (`.php`, `.jsp`, `.aspx`) where it can run; polyglots; `.htaccess` tricks |
| **Path traversal** | Filename `../../evil.png` overwrites files (zip slip for archives) |
| **Content-type / extension bypass** | Double ext `.php.png`, null byte, case `.PhP`, trailing dot/space, magic-byte spoof, `Content-Type` swap |
| **DoS / image lib** | Decompression bombs, malformed images (ImageMagick/Ghostscript/ExifTool history) |
| **SSRF/metadata** | SVG with external refs; image processors fetching URLs |

## Key questions
1. Where is it stored and **from what origin is it served**? (Sandbox domain vs main app matters for XSS.)
2. `Content-Type` and `Content-Disposition` on download? (`attachment` prevents inline render.)
3. Is the file processed (thumbnailing, conversion, virus scan)? That processing is itself attack surface.
4. Are filenames sanitized? Reflected anywhere?
5. Access control on the stored file (IDOR on file IDs)?

## Impact
Ranges from low (self-only) to Critical (RCE). Stored XSS via SVG on main origin is a common, solid finding.

## Fix
Allow-list extensions + validate magic bytes + re-encode images, randomize stored names, serve from isolated origin with `Content-Disposition: attachment` and correct `Content-Type`, no execution in upload dir, scan archives for traversal.

## References
- [PortSwigger file upload](https://portswigger.net/web-security/file-upload) · [HackTricks upload](https://book.hacktricks.wiki/en/pentesting-web/file-upload/index.html)
