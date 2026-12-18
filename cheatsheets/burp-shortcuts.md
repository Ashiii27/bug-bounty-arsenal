# ⌨️ Burp Suite Shortcuts & Quick Workflow

## Default shortcuts (configurable in Settings → Hotkeys)
| Action | Shortcut |
|---|---|
| Send to Repeater | `Ctrl + R` |
| Send to Intruder | `Ctrl + I` |
| Switch to Repeater | `Ctrl + Shift + R` |
| Switch to Intruder | `Ctrl + Shift + I` |
| Switch to Proxy | `Ctrl + Shift + P` |
| Switch to Target | `Ctrl + Shift + T` |
| Send request (Repeater) | `Ctrl + Space` or `Ctrl + Enter` |
| Forward (Proxy intercept) | `Ctrl + F` |
| Toggle intercept | `Ctrl + T` |
| URL-decode selection | `Ctrl + Shift + U` |
| URL-encode selection | `Ctrl + U` |
| Cut/Copy/Paste | `Ctrl + X/C/V` |
| Search within message | `Ctrl + S` (in editor) / use Inspector |

## Fast hunting workflow
1. Browse app (embedded browser) authenticated → populates Target sitemap.
2. Filter Target → Scope; "show only in-scope".
3. Right-click interesting requests → **Send to Repeater**; rename tabs.
4. For IDOR: **Autorize** on (paste low-priv/other-user cookies) → browse as high-priv → it flags accessible stuff.
5. For hidden params/headers/cache: run **Param Miner**.
6. For races: Repeater tab group → **Send group in parallel (single-packet)**.
7. Save/annotate keepers in **Organizer**; export to notes.

## Match & Replace recipes (Proxy settings)
- Add program header: Type=Request header, Replace=`X-Bug-Bounty: ashiii27`
- Force auth header on all requests
- Strip caching headers while testing cache bugs

## Intruder quick use
- **Sniper**: one position, one list (ID sweep).
- **Cluster bomb**: multiple positions × lists.
- Add payloads, set resource-pool throttle (respect rate limits), Start attack, sort by status/length.

## Tip
Community edition throttles Intruder — use **Turbo Intruder** (extension) or `ffuf` for heavy fuzzing.
