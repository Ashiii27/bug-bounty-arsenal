# 🌐 Subdomain Enumeration

## 1. Passive sources

```bash
# subfinder: aggregates dozens of passive sources (configure API keys!)
subfinder -d example.com -all -recursive -silent -o subs_subfinder.txt

# assetfinder
assetfinder --subs-only example.com > subs_assetfinder.txt

# amass (passive mode; slower but thorough)
amass enum -passive -d example.com -o subs_amass.txt

# Certificate transparency via crt.sh
curl -s "https://crt.sh/?q=%25.example.com&output=json" \
  | jq -r '.[].name_value' | sed 's/\*\.//g' | sort -u > subs_crtsh.txt

# Chaos dataset (needs PDCP API key)
chaos -d example.com -silent -o subs_chaos.txt

# GitHub code search for subdomains
github-subdomains -d example.com -t "$GITHUB_TOKEN" -o subs_github.txt

# Merge
cat subs_*.txt | sort -u > all_subs.txt
```

### subfinder provider config
`~/.config/subfinder/provider-config.yaml`
```yaml
virustotal: [YOUR_KEY]
securitytrails: [YOUR_KEY]
censys: [API_ID:API_SECRET]
shodan: [YOUR_KEY]
chaos: [YOUR_KEY]
github: [ghp_token1, ghp_token2]
alienvault: [YOUR_KEY]
urlscan: [YOUR_KEY]
```

## 2. Active: DNS brute force (check policy)

```bash
# Get fresh resolvers
wget -q https://raw.githubusercontent.com/trickest/resolvers/main/resolvers.txt -O resolvers.txt

# puredns: fast brute force + wildcard filtering
puredns bruteforce best-dns-wordlist.txt example.com -r resolvers.txt -w subs_brute.txt

# shuffledns (massdns wrapper)
shuffledns -d example.com -w wordlist.txt -r resolvers.txt -mode bruteforce -o subs_shuffledns.txt
```

Wordlists: Assetnote `best-dns-wordlist.txt`, SecLists `Discovery/DNS/`, n0kovo subdomains.

## 3. Permutations / alterations

```bash
# alterx: pattern-based permutations from known subs
cat all_subs.txt | alterx -silent | dnsx -silent -r resolvers.txt > subs_permutations.txt

# dnsgen + puredns
cat all_subs.txt | dnsgen - | puredns resolve -r resolvers.txt -w subs_dnsgen.txt
```

Permutations find `api-v2-staging.example.com` when you already know `api-staging` and `api-v2`.

## 4. Resolve & probe

```bash
# Resolve and keep records
dnsx -l all_subs.txt -silent -a -cname -resp -o resolved.txt

# Probe HTTP(S) with useful metadata
httpx -l all_subs.txt -silent -title -status-code -tech-detect -web-server \
      -content-length -follow-redirects -ip -cdn -o live.txt
```

## 5. Other techniques
- **Reverse DNS / PTR** on owned IP ranges ([asset-discovery.md](asset-discovery.md))
- **Favicon hash** search on Shodan: `httpx -favicon` then `http.favicon.hash:<hash>`
- **TLS cert SANs** from IPs: `tlsx -l ips.txt -san -cn -silent`
- **CSP headers** often list internal subdomains: `httpx -csp-probe`
- **JS files and source maps** reference internal hosts ([javascript-analysis.md](javascript-analysis.md))
- **Recursive enumeration** on interesting subs (`*.dev.example.com`)
- **VHost discovery**: `ffuf -w vhosts.txt -u https://IP -H "Host: FUZZ.example.com" -fs <baseline>`

## 6. Subdomain takeover
```bash
# Check dangling CNAMEs
dnsx -l all_subs.txt -cname -resp -silent | tee cnames.txt
nuclei -l all_subs.txt -t http/takeovers/ -t dns/ -rl 50
subzy run --targets all_subs.txt
```
Reference: [can-i-take-over-xyz](https://github.com/EdOverflow/can-i-take-over-xyz). Details in [subdomain-takeover.md](../03-vulnerabilities/subdomain-takeover.md).
