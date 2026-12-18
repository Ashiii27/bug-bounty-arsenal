# 📄 XML External Entity (XXE)

## What it is
An XML parser processes attacker-defined external entities → file read, SSRF, sometimes RCE/DoS.

## Where to look
Any XML input: SOAP APIs, SAML, SVG uploads, DOCX/XLSX/PPTX (zip of XML), RSS/feed import, sitemap upload, XML-based config import, `Content-Type: application/xml` or `text/xml`, REST endpoints that also accept XML if you switch the content type.

## How to test
1. Does it accept XML? Try switching `Content-Type` to `application/xml` on a JSON endpoint.
2. Classic file read (prove with a benign file where possible):
   ```xml
   <?xml version="1.0"?>
   <!DOCTYPE r [<!ENTITY x SYSTEM "file:///etc/hostname">]>
   <r>&x;</r>
   ```
3. **Blind / OOB** via external DTD on your server (exfil to interactsh). Use error-based or OOB when output isn't reflected.
4. **SSRF via XXE**: `SYSTEM "http://169.254.169.254/..."`.
5. **File upload XXE**: craft a malicious SVG/DOCX.

## Impact
Local file disclosure (configs, source, `/etc/passwd`), SSRF to internal/cloud, DoS (billion laughs — don't actually run it on prod), occasionally RCE (`expect://`, certain PHP wrappers).

## Fix
Disable DTDs / external entities in the parser (`FEATURE_SECURE_PROCESSING`, `disallow-doctype-decl`), use JSON, patch SAML libs.

## References
- [PortSwigger XXE](https://portswigger.net/web-security/xxe)
- [PayloadsAllTheThings: XXE](https://github.com/swisskyrepo/PayloadsAllTheThings/tree/master/XXE%20Injection)
