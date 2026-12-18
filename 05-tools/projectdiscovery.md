# 🛰️ The ProjectDiscovery Suite

[ProjectDiscovery](https://projectdiscovery.io) builds the de-facto open-source recon/scanning stack. The tools chain together via stdin/stdout.

## The pipeline
```bash
subfinder -d example.com -all -silent \
  | dnsx -silent \
  | httpx -silent -title -tech-detect -status-code \
  | nuclei -rl 50 -severity low,medium,high,critical
```

## Tools at a glance
| Tool | Role |
|---|---|
| **subfinder** | Passive subdomain enumeration |
| **dnsx** | DNS resolution & records at scale |
| **httpx** | HTTP probing, tech detect, titles, screenshots |
| **naabu** | Fast SYN/CONNECT port scanning |
| **katana** | Crawling (headless, JS-aware) |
| **nuclei** | Template-based vulnerability scanning |
| **alterx** | Subdomain permutation generation |
| **asnmap** | ASN → CIDR mapping |
| **mapcidr** | CIDR expansion/aggregation |
| **tlsx** | TLS grabbing (SANs, issuers) |
| **uncover** | Query Shodan/Censys/FOFA/etc. |
| **chaos-client** | Access PD's recon dataset |
| **interactsh-client** | OOB interaction server (blind SSRF/RCE/XXE) |
| **cvemap** | Browse/scan for CVEs |
| **notify** | Pipe results to Slack/Discord/Telegram |
| **cdncheck** | Flag CDN/WAF IPs |

## Config
- Store API keys in `~/.config/subfinder/provider-config.yaml` and `~/.pdcp/` (PDCP key for Chaos/cloud upload).
- Keep nuclei templates updated: `nuclei -update-templates` (daily in automation).
- Global rate limiting: `-rl` / `-rate` on every tool to respect program limits.

## Install
```bash
# Via the install script in this repo, or:
go install github.com/projectdiscovery/pdtm/cmd/pdtm@latest && pdtm -ia   # installs all PD tools
```

## Docs
[docs.projectdiscovery.io](https://docs.projectdiscovery.io) · nuclei templates: [nuclei-templates.md](nuclei-templates.md)
