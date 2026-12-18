#!/usr/bin/env bash
# monitor.sh — detect NEW subdomains for a target since last run, and notify.
# Run from cron/systemd on a VPS. Only use on AUTHORIZED, in-scope targets.
#
# Usage: ./monitor.sh example.com [/path/to/state-dir]
# Notifications: uses ProjectDiscovery 'notify' if installed & configured
#   (~/.config/notify/provider-config.yaml for Slack/Discord/Telegram).
set -euo pipefail
have(){ command -v "$1" >/dev/null 2>&1; }

DOMAIN="${1:-}"; STATE="${2:-$HOME/.bb-monitor}"
[ -n "$DOMAIN" ] || { echo "Usage: $0 <domain> [state-dir]"; exit 1; }
have subfinder || { echo "subfinder required"; exit 1; }
mkdir -p "$STATE/$DOMAIN"
KNOWN="$STATE/$DOMAIN/known.txt"; touch "$KNOWN"

CUR="$(mktemp)"; NEW="$(mktemp)"
trap 'rm -f "$CUR" "$NEW"' EXIT

subfinder -d "$DOMAIN" -all -silent 2>/dev/null | sort -u > "$CUR"
# Probe liveness of current set (optional, keeps notification useful)
comm -13 "$KNOWN" "$CUR" > "$NEW" || true

COUNT="$(wc -l < "$NEW" | tr -d ' ')"
if [ "$COUNT" -gt 0 ]; then
  echo "[*] $COUNT new subdomain(s) for $DOMAIN:"
  cat "$NEW"
  if have httpx; then
    echo "[*] Live among the new ones:"
    httpx -l "$NEW" -silent -title -status-code 2>/dev/null || true
  fi
  if have notify; then
    { echo "🆕 New subdomains for $DOMAIN ($COUNT):"; cat "$NEW"; } | notify -silent 2>/dev/null || true
  fi
  # merge into known
  sort -u "$KNOWN" "$CUR" -o "$KNOWN"
else
  echo "[*] No new subdomains for $DOMAIN."
  sort -u "$KNOWN" "$CUR" -o "$KNOWN"
fi

# Example cron (every 6h):
#   0 */6 * * * /path/to/monitor.sh example.com >> ~/.bb-monitor/example.com/log 2>&1
