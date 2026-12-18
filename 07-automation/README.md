# 🤖 Automation & Monitoring

Automation's job is **finding surface and change**, not finding bugs for you. Use it to free time for manual testing.

## What to automate (good ROI)
- **Subdomain/asset monitoring** → alert on new hosts ([`scripts/monitor.sh`](../scripts/monitor.sh))
- **JS change detection** → new endpoints before features launch
- **Nuclei runs** on new/changed hosts (exposures, takeovers, CVEs)
- **Screenshot diffs** of login/admin pages
- **Scope watching** (program adds assets)
- **Secret scanning** on the org's new public repos

## What NOT to automate
- Submitting reports (always human-verified)
- Business logic, IDOR, auth flows (needs understanding)
- Anything that ignores rate limits or scope

## A simple monitoring stack on a VPS
1. **VPS**: small Debian box (any provider). Keep it patched; firewall everything but SSH.
2. **Install tools**: run [`scripts/install.sh`](../scripts/install.sh).
3. **Per target**: a cron that runs recon + monitor and notifies on diffs.
4. **Notifications**: ProjectDiscovery `notify` → Slack/Discord/Telegram.
   `~/.config/notify/provider-config.yaml`:
   ```yaml
   discord:
     - id: "bb"
       discord_webhook_url: "https://discord.com/api/webhooks/XXXX"
   ```
5. **Store state** so you only get *new* things.

### Example cron
```cron
# new subdomains every 6 hours
0 */6 * * * /home/user/bug-bounty-arsenal/scripts/monitor.sh example.com >> ~/.bb-monitor/example.com/log 2>&1
# nuclei on live hosts nightly (ensure program allows active scanning + rate limit)
30 2 * * * nuclei -l ~/recon/example.com/live_urls.txt -rl 30 -t ~/nuclei-templates/ -silent | notify -silent
```

## Change detection patterns
- **New subdomains**: `subfinder` diff (monitor.sh).
- **JS diff**: hash each JS file; on change, re-extract endpoints and alert.
  ```bash
  # pseudo: for each js url -> curl -s | sha256sum ; compare to stored ; if changed, run js-endpoints.sh and notify
  ```
- **Content/response diff**: `httpx -store-response` + compare, or [notify-on-diff tools].

## Frameworks (optional)
Orchestrators like **reconftw**, **Osmedeus**, or custom pipelines chain these tools. Use them to *learn* a good flow, but understand each step — a black-box pipeline produces the exact "slop" programs now reject. Prefer your own small, understood scripts.

## Golden rules
- **Rate limit everything.** Respect the program; don't DoS.
- **Keep API keys off the repo** (`.gitignore` covers `config/`).
- **Human reviews every finding** before it becomes a report.
- **Scope-filter before scanning** ([`scripts/scope-filter.py`](../scripts/scope-filter.py)).
