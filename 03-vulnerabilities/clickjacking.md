# 🖱️ Clickjacking

## What it is
The target page is framed by an attacker site and overlaid so the victim clicks something they didn't intend.

## How to test
```html
<iframe src="https://target.com/sensitive-action" style="opacity:0.1;width:800px;height:600px"></iframe>
```
If it loads framed and the action is sensitive & state-changing with one/few clicks → potential clickjacking. Check headers:
- `X-Frame-Options: DENY/SAMEORIGIN`
- `Content-Security-Policy: frame-ancestors 'self'` (modern, overrides XFO)

## Severity reality
- On **non-sensitive** pages → almost always out of scope / informational.
- Worth reporting when a **meaningful state-changing action** (delete account, change permission, transfer, OAuth consent) is frameable with little interaction.
- Strong variant: combine with drag-and-drop or input to achieve account changes.

## Fix
`frame-ancestors` CSP (+ `X-Frame-Options` for old browsers), require confirmation/re-auth for sensitive actions, SameSite cookies.
