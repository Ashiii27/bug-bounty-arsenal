# 🧩 JavaScript Analysis

Modern apps ship their entire frontend (and a map of the backend API) in JS. This is one of the highest-ROI recon activities.

## Collect JS files
```bash
# From crawls & archives
cat urls.txt | grep -Ei '\.js(\?|$)' | sort -u > js_urls.txt
katana -u https://app.example.com -jc -em js -silent >> js_urls.txt
subjs -i live_hosts.txt >> js_urls.txt     # extracts <script src> from pages
sort -u js_urls.txt -o js_urls.txt

# Download them (keep for diffing later)
mkdir -p js && while read -r u; do
  f="js/$(echo "$u" | md5sum | cut -c1-12).js"; curl -sk "$u" -o "$f"; echo "$f $u" >> js/index.txt
done < js_urls.txt
```

## Extract endpoints & secrets
```bash
# This repo's helper (endpoints, paths, keys-looking strings)
./scripts/js-endpoints.sh js_urls.txt

# Popular tools
python3 linkfinder.py -i https://app.example.com/main.js -o cli
cat js_urls.txt | jsluice urls          # BishopFox jsluice: URLs, paths
cat js_urls.txt | jsluice secrets       # API keys, tokens
trufflehog filesystem js/ --only-verified
```

## Source maps (`.js.map`): jackpot
If `main.abc123.js` exists, try `main.abc123.js.map`. Source maps reconstruct the original source tree, comments and all.
```bash
sourcemapper -url https://app.example.com/static/js/main.abc123.js.map -output ./src
```

## What to look for
| Look for | Why |
|---|---|
| API routes (`/api/v1/admin/...`, `/internal/`) | Hidden/admin functionality → BFLA/IDOR |
| Feature flags (`isBeta`, `enableX`, `role === 'admin'`) | Hidden features you can force-enable |
| Hardcoded keys (AWS, Google, Stripe, Algolia, Mapbox, Sentry, Firebase) | Validate with [keyhacks](https://github.com/streaak/keyhacks). Many are public by design (check before reporting) |
| `postMessage` listeners, `innerHTML`, `eval`, `document.write`, `location =` | DOM XSS / open redirect sinks |
| GraphQL queries & mutations | Full schema even when introspection is off |
| Internal hostnames, staging URLs, S3 buckets | New targets |
| Comments, TODOs, developer names | Context, sometimes credentials |

## Tips
- **Beautify** before reading: `js-beautify`, Chrome DevTools "pretty print", or Burp's JS beautifier.
- **Monitor JS changes** daily for new endpoints before features launch ([07-automation](../07-automation/README.md)).
- Use DevTools **Sources → Search across all files** (Ctrl+Shift+F) for `api/`, `admin`, `token`, `secret`, `postMessage`.
- Webpack apps: look for chunk manifests to load lazy chunks you never triggered in the UI.
- AI assistants are great at summarizing a 2 MB bundle into a route/permissions map, but verify every route manually ([ai-assisted-hunting.md](../05-tools/ai-assisted-hunting.md)).
