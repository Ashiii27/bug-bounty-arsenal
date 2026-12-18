# 🪧 Subdomain Takeover

## What it is
A DNS record (usually CNAME) points to a third-party service that no longer owns the resource, so you can claim it and serve content on the target's subdomain.

## Where to look
Dangling CNAMEs to: GitHub Pages, S3/CloudFront, Azure, Heroku, Shopify, Fastly, Netlify, Vercel, Zendesk, Readme, Surge, Tumblr, etc. Also `NS` and `MX` takeovers.

## How to test
```bash
dnsx -l subs.txt -cname -resp -silent | tee cnames.txt
nuclei -l subs.txt -t http/takeovers/
subzy run --targets subs.txt
```
Manual: resolve the CNAME, visit it — a "no such app / bucket / repo" fingerprint means it may be claimable. Cross-check [can-i-take-over-xyz](https://github.com/EdOverflow/can-i-take-over-xyz) for the exact service's signature.

## Proving it (ethically)
Claim the resource and host a **harmless proof page** (e.g. a text file with your bug-bounty handle + timestamp). Do **not** serve phishing, collect cookies, or host anything else. Document, then report. Remove your claim after triage if asked.

## Impact
Serve content on a trusted subdomain → phishing, cookie theft (if cookies scoped to parent domain), OAuth redirect abuse, CSP bypass, bypass of same-site trust. Medium–High.

## Fix
Remove dangling DNS records, claim resources before pointing DNS, monitor DNS, use verification tokens.
