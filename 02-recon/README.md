# 🔭 Recon Overview

Recon answers one question: **what exists that I'm allowed to test, and what is most likely to be vulnerable?**

## The recon pipeline

```
Seed (root domains, org name, ASNs, acquisitions)
  │
  ├─► Subdomain enumeration (passive → active → permutations)   → subdomain-enumeration.md
  ├─► Asset discovery (ASN/IP ranges, cloud, reverse WHOIS)       → asset-discovery.md
  │
  ▼
Scope filter  (scripts/scope-filter.py)  ← never skip this
  │
  ▼
Resolve (dnsx) → Probe HTTP (httpx) → Port scan (naabu, if allowed)
  │
  ▼
Fingerprint (tech, titles, status) → Screenshots (gowitness)
  │
  ▼
Crawl + historical URLs (katana, gau, waybackurls)               → content-discovery.md
  │
  ├─► JS files → endpoints, secrets, routes                       → javascript-analysis.md
  ├─► Parameters (arjun, paramspider, x8)
  └─► Directory/file brute force (ffuf, feroxbuster)
  │
  ▼
Targeted checks (nuclei, takeover checks)  →  MANUAL HUNTING
```

Run the whole thing with [`scripts/recon.sh`](../scripts/recon.sh).

## Passive vs active

| Passive (always fine) | Active (check policy) |
|---|---|
| Certificate transparency, DNS datasets, search engines, archives, GitHub | DNS brute force, port scans, directory brute force, nuclei scans |
| Zero traffic to target | Sends traffic: **respect rate limits**, add program headers |

## API keys that dramatically improve results
Configure in `~/.config/subfinder/provider-config.yaml` (see [subdomain-enumeration.md](subdomain-enumeration.md)):
- **Free tiers:** VirusTotal, SecurityTrails, Censys, Shodan (cheap lifetime deals often), Chaos (ProjectDiscovery), GitHub token, AlienVault OTX, URLScan, BeVigil, FullHunt, LeakIX, Netlas
- Paid upgrades only once you're earning.

## Prioritization heuristics
Look first at:
1. Non-standard titles: "Dashboard", "Login", "Admin", "Jenkins", "Swagger UI", "Index of /"
2. Status 401/403 on interesting hosts (try bypasses, content discovery)
3. Old tech/versions, unusual ports (8080, 8443, 9000, 3000, 5000)
4. Hosts with `dev`, `stage`, `test`, `uat`, `internal`, `corp`, `vpn`, `sso`, `api`, `beta`
5. Recently created subdomains (monitoring diff)
6. Hosts behind a different WAF/CDN than the main site (or none at all)
