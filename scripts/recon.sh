#!/usr/bin/env bash
# recon.sh — passive-first recon pipeline for an AUTHORIZED bug bounty target.
# Passive by default. --active enables DNS brute force, port scan, and nuclei.
# ALWAYS confirm the program allows active scanning and respect its rate limits.
#
# Usage:
#   ./recon.sh -d example.com [-s scope.txt] [-x out-of-scope.txt] [--active] [-o outdir] [-r rate]
#
# Requires: subfinder, dnsx, httpx (ProjectDiscovery). Optional: assetfinder,
#   github-subdomains, gau, waybackurls, katana, uro, gf, puredns, naabu,
#   gowitness, nuclei, subzy. Missing optional tools are skipped with a note.
set -euo pipefail

DOMAIN=""; SCOPE=""; OOS=""; ACTIVE=0; RATE=50
OUT="recon-output"
err() { printf '\e[31m[!]\e[0m %s\n' "$*" >&2; }
log() { printf '\e[32m[*]\e[0m %s\n' "$*"; }
skip(){ printf '\e[33m[-]\e[0m %s not found, skipping %s\n' "$1" "$2"; }
have(){ command -v "$1" >/dev/null 2>&1; }

while [ $# -gt 0 ]; do
  case "$1" in
    -d) DOMAIN="$2"; shift 2;;
    -s) SCOPE="$2"; shift 2;;
    -x) OOS="$2"; shift 2;;
    -o) OUT="$2"; shift 2;;
    -r) RATE="$2"; shift 2;;
    --active) ACTIVE=1; shift;;
    -h|--help) grep '^#' "$0" | sed 's/^# \{0,1\}//'; exit 0;;
    *) err "Unknown arg: $1"; exit 1;;
  esac
done
[ -n "$DOMAIN" ] || { err "Need -d <domain>"; exit 1; }
for req in subfinder dnsx httpx; do have "$req" || { err "Required tool '$req' missing. Run install.sh"; exit 1; }; done

OUT="${OUT}/${DOMAIN}"; mkdir -p "$OUT"
log "Target: $DOMAIN | active=$ACTIVE | rate=$RATE | out=$OUT"
[ "$ACTIVE" -eq 1 ] && err "ACTIVE mode: ensure the program permits DNS brute force, port scans and nuclei, and that $RATE req/s is within limits."

# 1. Passive subdomain enumeration -------------------------------------------
log "Subdomain enumeration (passive)..."
subfinder -d "$DOMAIN" -all -silent > "$OUT/subs_subfinder.txt" 2>/dev/null || true
have assetfinder && assetfinder --subs-only "$DOMAIN" > "$OUT/subs_assetfinder.txt" 2>/dev/null || skip assetfinder "assetfinder"
if have github-subdomains && [ -n "${GITHUB_TOKEN:-}" ]; then
  github-subdomains -d "$DOMAIN" -t "$GITHUB_TOKEN" -o "$OUT/subs_github.txt" 2>/dev/null || true
fi
curl -fsS "https://crt.sh/?q=%25.${DOMAIN}&output=json" 2>/dev/null \
  | jq -r '.[].name_value' 2>/dev/null | sed 's/\*\.//g' | sort -u > "$OUT/subs_crtsh.txt" || true
cat "$OUT"/subs_*.txt 2>/dev/null | grep -Ei "(^|\.)${DOMAIN//./\\.}$" | sort -u > "$OUT/all_subs.txt" || true
log "  collected $(wc -l < "$OUT/all_subs.txt" 2>/dev/null || echo 0) unique subdomains"

# 2. Optional active brute force ---------------------------------------------
if [ "$ACTIVE" -eq 1 ] && have puredns; then
  RES="${HOME}/wordlists/resolvers.txt"; WL="${HOME}/wordlists/SecLists/Discovery/DNS/subdomains-top1million-110000.txt"
  if [ -f "$RES" ] && [ -f "$WL" ]; then
    log "Active DNS brute force (puredns)..."
    puredns bruteforce "$WL" "$DOMAIN" -r "$RES" -q 2>/dev/null | anew "$OUT/all_subs.txt" >/dev/null || true
  else skip "wordlist/resolvers" "DNS brute force"; fi
fi

# 3. Resolve ------------------------------------------------------------------
log "Resolving (dnsx)..."
dnsx -l "$OUT/all_subs.txt" -silent -a -resp -o "$OUT/resolved.txt" 2>/dev/null || true

# 4. Scope filter -------------------------------------------------------------
SCOPE_ARGS=()
[ -n "$SCOPE" ] && SCOPE_ARGS+=(-s "$SCOPE")
[ -n "$OOS" ]   && SCOPE_ARGS+=(-x "$OOS")
if [ ${#SCOPE_ARGS[@]} -gt 0 ] && [ -f "$(dirname "$0")/scope-filter.py" ]; then
  log "Applying scope filter..."
  python3 -I "$(dirname "$0")/scope-filter.py" "${SCOPE_ARGS[@]}" -i "$OUT/all_subs.txt" -o "$OUT/in_scope.txt" || cp "$OUT/all_subs.txt" "$OUT/in_scope.txt"
else
  cp "$OUT/all_subs.txt" "$OUT/in_scope.txt"
  [ ${#SCOPE_ARGS[@]} -gt 0 ] && err "scope-filter.py not found; using all subs. VERIFY SCOPE MANUALLY."
fi

# 5. HTTP probe ---------------------------------------------------------------
log "Probing HTTP services (httpx)..."
httpx -l "$OUT/in_scope.txt" -silent -title -status-code -tech-detect -web-server \
      -follow-redirects -rate-limit "$RATE" -o "$OUT/live.txt" 2>/dev/null || true
awk '{print $1}' "$OUT/live.txt" 2>/dev/null | sort -u > "$OUT/live_urls.txt" || true
log "  $(wc -l < "$OUT/live_urls.txt" 2>/dev/null || echo 0) live hosts"

# 6. Optional port scan -------------------------------------------------------
if [ "$ACTIVE" -eq 1 ] && have naabu; then
  log "Port scan (naabu, top 1000)..."
  naabu -l "$OUT/in_scope.txt" -top-ports 1000 -rate "$((RATE*10))" -silent -o "$OUT/ports.txt" 2>/dev/null || true
fi

# 7. URLs & JS ----------------------------------------------------------------
log "Collecting URLs (archives + crawl)..."
: > "$OUT/urls_raw.txt"
have gau && gau "$DOMAIN" --subs 2>/dev/null >> "$OUT/urls_raw.txt" || skip gau "gau"
have waybackurls && (echo "$DOMAIN" | waybackurls 2>/dev/null >> "$OUT/urls_raw.txt") || skip waybackurls "waybackurls"
if have katana && [ -s "$OUT/live_urls.txt" ]; then
  katana -list "$OUT/live_urls.txt" -silent -jc -d 2 -rate-limit "$RATE" 2>/dev/null >> "$OUT/urls_raw.txt" || true
fi
if have uro; then uro -i "$OUT/urls_raw.txt" 2>/dev/null | sort -u > "$OUT/urls.txt" || sort -u "$OUT/urls_raw.txt" > "$OUT/urls.txt"
else sort -u "$OUT/urls_raw.txt" > "$OUT/urls.txt"; fi
grep -iE '\.js(\?|$)' "$OUT/urls.txt" 2>/dev/null | sort -u > "$OUT/js_urls.txt" || true
log "  $(wc -l < "$OUT/urls.txt" 2>/dev/null || echo 0) urls, $(wc -l < "$OUT/js_urls.txt" 2>/dev/null || echo 0) JS files"

# 8. gf pattern triage --------------------------------------------------------
if have gf; then
  log "Triaging URLs by vuln pattern (gf)..."
  mkdir -p "$OUT/gf"
  for p in ssrf redirect xss sqli lfi rce ssti idor; do
    gf "$p" < "$OUT/urls.txt" 2>/dev/null | sort -u > "$OUT/gf/$p.txt" || true
  done
fi

# 9. Screenshots --------------------------------------------------------------
if have gowitness && [ -s "$OUT/live_urls.txt" ]; then
  log "Screenshots (gowitness)..."
  gowitness scan file -f "$OUT/live_urls.txt" --screenshot-path "$OUT/screens" >/dev/null 2>&1 || true
fi

# 10. Subdomain takeover ------------------------------------------------------
if have subzy; then
  log "Subdomain takeover check (subzy)..."
  subzy run --targets "$OUT/in_scope.txt" --hide_fails 2>/dev/null > "$OUT/takeover.txt" || true
fi

# 11. Optional nuclei ---------------------------------------------------------
if [ "$ACTIVE" -eq 1 ] && have nuclei && [ -s "$OUT/live_urls.txt" ]; then
  log "Nuclei scan (exposures/misconfig/cves)..."
  nuclei -l "$OUT/live_urls.txt" -rate-limit "$RATE" \
    -t http/exposures/ -t http/misconfiguration/ -t http/takeovers/ -t http/cves/ \
    -severity low,medium,high,critical -silent -o "$OUT/nuclei.txt" 2>/dev/null || true
fi

log "Recon complete. Review: $OUT/"
printf '  live hosts : %s\n  urls       : %s\n  js files   : %s\n  gf hits    : %s\n' \
  "$OUT/live.txt" "$OUT/urls.txt" "$OUT/js_urls.txt" "$OUT/gf/"
echo "Now do the MANUAL work — recon just finds the surface."
