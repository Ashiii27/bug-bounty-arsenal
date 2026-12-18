# 🧰 Master Tool Catalog

Install most of these with [`scripts/install.sh`](../scripts/install.sh). Learn each tool **manually** before putting it in automation. One example command per tool — see each tool's docs for full options.

> Rule: a tool **finds candidates**; **you** confirm and judge impact. Never submit raw tool output.

## Proxies & all-rounders
| Tool | Purpose | Example |
|---|---|---|
| [Burp Suite](https://portswigger.net/burp) | The core web proxy; Repeater/Intruder/extensions | See [burp-suite.md](burp-suite.md) |
| [Caido](https://caido.io) | Modern, fast Burp alternative (Rust) | See [caido.md](caido.md) |
| [mitmproxy](https://mitmproxy.org/) | Scriptable proxy, great for mobile/API | `mitmproxy -p 8080` |

## Recon — subdomains & assets
| Tool | Purpose | Example |
|---|---|---|
| [subfinder](https://github.com/projectdiscovery/subfinder) | Passive subdomain enum | `subfinder -d x.com -all -silent` |
| [amass](https://github.com/owasp-amass/amass) | Deep enum + graph | `amass enum -passive -d x.com` |
| [assetfinder](https://github.com/tomnomnom/assetfinder) | Quick passive subs | `assetfinder --subs-only x.com` |
| [puredns](https://github.com/d3mondev/puredns) | Brute + resolve + wildcard filter | `puredns bruteforce w.txt x.com -r res.txt` |
| [dnsx](https://github.com/projectdiscovery/dnsx) | Fast DNS resolver/toolkit | `dnsx -l subs.txt -a -resp` |
| [alterx](https://github.com/projectdiscovery/alterx) | Subdomain permutations | `cat subs | alterx \| dnsx` |
| [asnmap](https://github.com/projectdiscovery/asnmap) | ASN → CIDR | `asnmap -org "X" -silent` |
| [mapcidr](https://github.com/projectdiscovery/mapcidr) | CIDR math | `mapcidr -cl cidrs.txt` |
| [chaos-client](https://github.com/projectdiscovery/chaos-client) | PD recon dataset | `chaos -d x.com -silent` |
| [github-subdomains](https://github.com/gwen001/github-subdomains) | Subs from GitHub | `github-subdomains -d x.com` |
| [uncover](https://github.com/projectdiscovery/uncover) | Shodan/Censys/FOFA query | `uncover -q 'ssl:"x.com"'` |

## Recon — HTTP, ports, screenshots
| Tool | Purpose | Example |
|---|---|---|
| [httpx](https://github.com/projectdiscovery/httpx) | Probe hosts, tech, titles | `httpx -l subs.txt -td -title -sc` |
| [naabu](https://github.com/projectdiscovery/naabu) | Fast port scan | `naabu -l ips.txt -top-ports 1000` |
| [nmap](https://nmap.org/) | Deep port/service scan | `nmap -sCV -p- target` |
| [gowitness](https://github.com/sensepost/gowitness) | Screenshots | `gowitness scan file -f live.txt` |
| [tlsx](https://github.com/projectdiscovery/tlsx) | TLS data / SANs | `tlsx -l ips.txt -san -cn` |

## Recon — crawling, URLs, params, JS
| Tool | Purpose | Example |
|---|---|---|
| [katana](https://github.com/projectdiscovery/katana) | Crawler (JS-aware/headless) | `katana -u https://x.com -jc` |
| [gau](https://github.com/lc/gau) | Archived URLs | `gau x.com --subs` |
| [waybackurls](https://github.com/tomnomnom/waybackurls) | Wayback URLs | `echo x.com \| waybackurls` |
| [waymore](https://github.com/xnl-h4ck3r/waymore) | More archive sources + responses | `waymore -i x.com` |
| [gf](https://github.com/tomnomnom/gf) + [gf-patterns](https://github.com/1ndianl33t/Gf-Patterns) | Grep URLs by vuln pattern | `cat urls \| gf ssrf` |
| [uro](https://github.com/s0md3v/uro) | Dedup URLs | `cat urls \| uro` |
| [arjun](https://github.com/s0md3v/Arjun) | Param discovery | `arjun -u https://x.com/api` |
| [x8](https://github.com/Sh1Yo/x8) | Hidden param brute | `x8 -u https://x.com -w params` |
| [LinkFinder](https://github.com/GerbenJavado/LinkFinder) / [jsluice](https://github.com/BishopFox/jsluice) | Endpoints/secrets from JS | `cat js \| jsluice urls` |
| [subjs](https://github.com/lc/subjs) | Extract JS URLs | `subjs -i live.txt` |

## Content discovery
| Tool | Purpose | Example |
|---|---|---|
| [ffuf](https://github.com/ffuf/ffuf) | Fuzz dirs/params/vhosts | `ffuf -u https://x/FUZZ -w w.txt -ac` |
| [feroxbuster](https://github.com/epi052/feroxbuster) | Recursive content | `feroxbuster -u https://x -w w.txt` |
| [kiterunner](https://github.com/assetnote/kiterunner) | API route discovery | `kr scan hosts.txt -w routes.kite` |

## Scanning & templates
| Tool | Purpose | Example |
|---|---|---|
| [nuclei](https://github.com/projectdiscovery/nuclei) | Template-based scanner | `nuclei -l live.txt -rl 50` |
| [dalfox](https://github.com/hahwul/dalfox) | XSS scanner | `dalfox file urls.txt` |
| [sqlmap](https://github.com/sqlmapproject/sqlmap) | SQLi confirm/exploit | `sqlmap -r req.txt --batch` |
| [interactsh](https://github.com/projectdiscovery/interactsh) | OOB/blind callbacks | `interactsh-client` |
| [subzy](https://github.com/PentestPad/subzy) / [nuclei takeovers] | Subdomain takeover | `subzy run --targets subs.txt` |

## Specialized (see the relevant guide)
- **GraphQL**: graphw00f, InQL, clairvoyance, graphql-cop
- **JWT**: jwt_tool, Burp JWT Editor
- **Mobile**: MobSF, jadx, apktool, Frida, objection
- **Cloud**: prowler, ScoutSuite, pacu, cloud_enum, trufflehog
- **Web3**: Foundry, Slither, Echidna, Mythril
- **AI/LLM**: garak, PyRIT, promptfoo
- **Secrets**: trufflehog, gitleaks
- **Smuggling/cache**: Burp HTTP Request Smuggler, Param Miner

## Wordlists → [08-resources/wordlists-payloads.md](../08-resources/wordlists-payloads.md)
## Burp/Caido deep dives → [burp-suite.md](burp-suite.md), [caido.md](caido.md)
## Writing Nuclei templates → [nuclei-templates.md](nuclei-templates.md)
## Using AI assistants → [ai-assisted-hunting.md](ai-assisted-hunting.md)
