<div align="center">

# 🎯 Bug Bounty Arsenal

**A complete, practical, 2026-ready bug bounty handbook: methodology, recon, every major vulnerability class, tools (with usage), automation scripts, reporting templates and the best resources.**

Maintained by **Ashish** ([@Ashiii27](https://github.com/Ashiii27))

![License](https://img.shields.io/badge/license-MIT-green)
![Focus](https://img.shields.io/badge/focus-web%20%7C%20api%20%7C%20cloud%20%7C%20mobile%20%7C%20AI%20%7C%20web3-blue)
![Updated](https://img.shields.io/badge/updated-Dec%202026-orange)

</div>

> ⚠️ **Read [DISCLAIMER.md](DISCLAIMER.md) first.** Everything here is for **authorized testing only**: bug bounty programs, VDPs, your own labs, or written permission. Always read the program policy and stay in scope.

---

## 🗺️ How to use this repo

| If you are... | Start here |
|---|---|
| Brand new to security | [00-getting-started/roadmap.md](00-getting-started/roadmap.md) |
| Know the basics, never hunted | [01-methodology/README.md](01-methodology/README.md) → [checklist](01-methodology/web-app-checklist.md) |
| Already hunting, want more bugs | [02-recon](02-recon/) + [03-vulnerabilities](03-vulnerabilities/) + [04-specialized](04-specialized/) |
| Setting up a machine | [`scripts/install.sh`](scripts/install.sh) + [05-tools](05-tools/README.md) |
| Writing a report | [06-reporting](06-reporting/README.md) + [templates/](templates/) |

## 📂 Structure

```
bug-bounty-arsenal/
├── 00-getting-started/     Roadmap, platforms, legal & ethics, the AI-era reality
├── 01-methodology/         End-to-end workflow, target selection, testing checklist
├── 02-recon/               Subdomains, assets, content discovery, JS analysis, OSINT
├── 03-vulnerabilities/     30+ vuln classes: what, where, how to test, impact, fixes
├── 04-specialized/         API, GraphQL, cloud, mobile, AI/LLM, Web3, supply chain, code review
├── 05-tools/               Master tool catalog with usage, Burp/Caido setup, Nuclei templates
├── 06-reporting/           Report writing, CVSS 4.0, triage, disputes, duplicates
├── 07-automation/          Pipelines, monitoring, VPS setup, notifications
├── 08-resources/           Labs, books, blogs, writeups, YouTube, podcasts, wordlists
├── 09-career/              Mindset, routine, money & taxes, burnout, going pro
├── scripts/                install.sh, recon.sh, scope filter, JS endpoint extractor, notifier
├── templates/              Report, notes, target tracker, Nuclei template
└── cheatsheets/            One-page quick references
```

## 🧭 Full index

### 00 · Getting started
- [Learning roadmap (0 → first bounty)](00-getting-started/roadmap.md)
- [Bug bounty platforms compared](00-getting-started/platforms.md)
- [Legal, scope & ethics](00-getting-started/legal-scope-ethics.md)
- [Bug bounty in the AI era (2026)](00-getting-started/ai-era-hunting.md)

### 01 · Methodology
- [The complete workflow](01-methodology/README.md)
- [Choosing a target](01-methodology/target-selection.md)
- [Web application testing checklist](01-methodology/web-app-checklist.md)
- [Taking notes & mapping an app](01-methodology/note-taking.md)

### 02 · Recon
- [Recon overview](02-recon/README.md)
- [Subdomain enumeration](02-recon/subdomain-enumeration.md)
- [Asset discovery (ASN, IPs, cloud, acquisitions)](02-recon/asset-discovery.md)
- [Content & endpoint discovery](02-recon/content-discovery.md)
- [JavaScript analysis](02-recon/javascript-analysis.md)
- [OSINT, dorking & leaked secrets](02-recon/osint-dorking.md)

### 03 · Vulnerabilities
See the [vulnerability index](03-vulnerabilities/README.md) (mapped to OWASP Top 10:2025).

### 04 · Specialized targets
- [API security (REST)](04-specialized/api-security.md) · [GraphQL](04-specialized/graphql.md)
- [Cloud (AWS/GCP/Azure)](04-specialized/cloud-security.md)
- [Android](04-specialized/mobile-android.md) · [iOS](04-specialized/mobile-ios.md)
- [AI / LLM / agent security](04-specialized/ai-llm-security.md)
- [Web3 & smart contracts](04-specialized/web3-smart-contracts.md)
- [Supply chain & CI/CD](04-specialized/supply-chain-cicd.md)
- [Source code review](04-specialized/source-code-review.md)
- [Thick client & desktop / Electron](04-specialized/thick-client-electron.md)

### 05 · Tools
- [Master tool catalog](05-tools/README.md)
- [Burp Suite setup & extensions](05-tools/burp-suite.md) · [Caido](05-tools/caido.md)
- [ProjectDiscovery suite](05-tools/projectdiscovery.md)
- [Writing Nuclei templates](05-tools/nuclei-templates.md)
- [Using AI assistants responsibly](05-tools/ai-assisted-hunting.md)

### 06 · Reporting
- [How to write reports that get paid](06-reporting/README.md)
- [Severity & CVSS 4.0](06-reporting/severity-cvss.md)
- [Triage, duplicates & disputes](06-reporting/triage-and-disputes.md)

### 07 · Automation
- [Automation guide & VPS setup](07-automation/README.md)

### 08 · Resources
- [Labs & practice](08-resources/labs-practice.md)
- [Books & courses](08-resources/books-courses.md)
- [Blogs, writeups & newsletters](08-resources/blogs-writeups.md)
- [YouTube, podcasts & communities](08-resources/youtube-podcasts-community.md)
- [Wordlists & payload collections](08-resources/wordlists-payloads.md)

### 09 · Career
- [Mindset, routine & avoiding burnout](09-career/mindset-routine.md)
- [Money, taxes & going full time](09-career/money-and-career.md)

## ⚡ Quick start

```bash
git clone https://github.com/Ashiii27/bug-bounty-arsenal.git
cd bug-bounty-arsenal

# 1. Install the toolkit (Debian / Ubuntu / Kali / WSL2)
chmod +x scripts/*.sh
./scripts/install.sh

# 2. Create a scope file for an authorized program
cat > scope.txt <<'EOF'
*.example.com
api.example.org
EOF
echo "admin.example.com" > out-of-scope.txt

# 3. Run recon (passive by default, add --active only if the program allows it)
./scripts/recon.sh -d example.com -s scope.txt -x out-of-scope.txt
```

## 🧠 The five rules

1. **Scope is law.** Out-of-scope testing can get you banned or worse.
2. **Depth beats breadth.** Learn one app better than its developers do.
3. **Impact pays, not bug classes.** Always ask "so what can an attacker actually do?"
4. **Verify everything yourself.** Never submit a scanner or AI output you haven't reproduced.
5. **Consistency compounds.** A little every day beats a weekend binge.

## 🤝 Contributing

PRs welcome — see [CONTRIBUTING.md](CONTRIBUTING.md). If this helped you land a bounty, a ⭐ is appreciated.

## 📜 License

[MIT](LICENSE) © 2026 Ashish (@Ashiii27)
