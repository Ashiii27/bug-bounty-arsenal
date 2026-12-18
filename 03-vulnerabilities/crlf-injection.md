# ↵ CRLF & HTTP Header Injection

## What it is
Injecting `\r\n` (`%0d%0a`) into a header-building context lets you add headers or split the response.

## Where to look
Redirects (`Location`), `Set-Cookie`, custom headers built from input, logging, email headers (`Subject`, `To`), URL params reflected into response headers.

## Tests
```
?url=%0d%0aSet-Cookie:+session=attacker
?q=%0d%0aX-Injected:+1
%0d%0a%0d%0a<html>...   (response splitting → reflected XSS on old stacks)
%E5%98%8D%E5%98%8A      (unicode CRLF bypass for some filters)
```
Email header injection: newline in a name/subject field adds `Bcc:`/`Cc:` or extra headers.

## Impact
Response splitting (XSS, cache poisoning), session fixation via injected `Set-Cookie`, open redirect, email header injection (spam/phishing from the app). Low–High by context.

## Fix
Strip/encode CR and LF before putting user data in headers, use framework header APIs, don't build emails by string concatenation.

## References
- [HackTricks CRLF](https://book.hacktricks.wiki/en/pentesting-web/crlf-0d-0a.html)
