#!/usr/bin/env bash
# js-endpoints.sh — pull likely endpoints/paths and secret-looking strings from JS files.
# Usage:
#   ./js-endpoints.sh js_urls.txt          # file of JS URLs (downloads them)
#   ./js-endpoints.sh -l local_dir/        # a directory of already-downloaded .js files
# Prefers jsluice if installed; always runs a regex fallback. Output: ./js-analysis/
set -euo pipefail
have(){ command -v "$1" >/dev/null 2>&1; }
log(){ printf '\e[32m[*]\e[0m %s\n' "$*"; }

OUT="js-analysis"; mkdir -p "$OUT/raw"
MODE="urls"; SRC="${1:-}"
[ "${1:-}" = "-l" ] && { MODE="local"; SRC="${2:-}"; }
[ -n "$SRC" ] || { echo "Usage: $0 <js_urls.txt> | -l <dir>"; exit 1; }

# Gather JS files
if [ "$MODE" = "urls" ]; then
  log "Downloading JS files from $SRC ..."
  i=0
  while IFS= read -r u; do
    [ -z "$u" ] && continue
    i=$((i+1))
    curl -fsSL --max-time 30 "$u" -o "$OUT/raw/$(printf '%04d' "$i").js" 2>/dev/null || true
  done < "$SRC"
else
  log "Using local JS dir $SRC ..."
  find "$SRC" -type f -name '*.js' -exec cp {} "$OUT/raw/" \; 2>/dev/null || true
fi
log "  $(find "$OUT/raw" -name '*.js' | wc -l) JS files"

# jsluice (preferred)
if have jsluice; then
  log "Running jsluice (urls + secrets)..."
  find "$OUT/raw" -name '*.js' -print0 | xargs -0 -r jsluice urls 2>/dev/null \
    | jq -r '.url? // empty' 2>/dev/null | sort -u > "$OUT/endpoints_jsluice.txt" || true
  find "$OUT/raw" -name '*.js' -print0 | xargs -0 -r jsluice secrets 2>/dev/null \
    > "$OUT/secrets_jsluice.json" || true
fi

# Regex fallback -------------------------------------------------------------
log "Regex extraction (fallback)..."
# Paths / endpoints
grep -rhoE "(\"|')(/[a-zA-Z0-9_?&=/.{}%:+-]{2,})(\"|')" "$OUT/raw" 2>/dev/null \
  | tr -d "\"'" | sort -u > "$OUT/endpoints_regex.txt" || true
# Absolute URLs
grep -rhoE "https?://[a-zA-Z0-9._~:/?#@!$&'()*+,;=%-]+" "$OUT/raw" 2>/dev/null \
  | sort -u > "$OUT/urls_regex.txt" || true
# Secret-looking tokens (REVIEW MANUALLY; many are false positives or public keys)
grep -rhoE "(AIza[0-9A-Za-z_-]{35}|AKIA[0-9A-Z]{16}|ghp_[0-9A-Za-z]{36}|xox[baprs]-[0-9A-Za-z-]{10,}|sk_live_[0-9A-Za-z]{10,}|eyJ[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,})" \
  "$OUT/raw" 2>/dev/null | sort -u > "$OUT/secrets_regex.txt" || true

# Merge endpoints
cat "$OUT"/endpoints_*.txt 2>/dev/null | sort -u > "$OUT/endpoints_all.txt" || true

log "Done. See:"
printf '  endpoints: %s\n  urls     : %s\n  secrets  : %s (VERIFY — validate read-only, mind public keys)\n' \
  "$OUT/endpoints_all.txt" "$OUT/urls_regex.txt" "$OUT/secrets_regex.txt"
echo "Reminder: use keyhacks to validate keys read-only; never access data with found creds unless the program allows it."
