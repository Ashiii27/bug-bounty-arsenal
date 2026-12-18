# ⚡ Recon One-Liners Cheatsheet

> Authorized, in-scope targets only. Rate-limit active steps. `$D` = domain.

```bash
D=example.com
```

## Subdomains → live
```bash
subfinder -d $D -all -silent | anew subs.txt
assetfinder --subs-only $D | anew subs.txt
curl -s "https://crt.sh/?q=%25.$D&output=json" | jq -r '.[].name_value' | sed 's/\*\.//g' | anew subs.txt
dnsx -l subs.txt -silent -a -resp | tee resolved.txt
httpx -l subs.txt -silent -title -sc -td -o live.txt
awk '{print $1}' live.txt | sort -u > live_urls.txt
```

## Permutations
```bash
cat subs.txt | alterx -silent | dnsx -silent | anew subs.txt
```

## URLs → triage
```bash
( gau $D --subs ; echo $D | waybackurls ; katana -list live_urls.txt -jc -silent ) | uro | sort -u > urls.txt
cat urls.txt | gf ssrf   | tee gf_ssrf.txt
cat urls.txt | gf redirect | tee gf_redirect.txt
cat urls.txt | gf xss    | tee gf_xss.txt
cat urls.txt | gf sqli   | tee gf_sqli.txt
cat urls.txt | gf lfi    | tee gf_lfi.txt
grep -iE '\.js(\?|$)' urls.txt | sort -u > js.txt
```

## JS mining
```bash
cat js.txt | jsluice urls   | sort -u > js_endpoints.txt
cat js.txt | jsluice secrets > js_secrets.json
# source maps
sourcemapper -url https://app.$D/static/js/main.js.map -output ./src
```

## Content discovery
```bash
ffuf -u https://app.$D/FUZZ -w ~/wordlists/SecLists/Discovery/Web-Content/raft-medium-directories.txt -ac -mc all -fc 404 -rate 50 -o ffuf.json
feroxbuster -u https://app.$D -w ~/wordlists/raft-medium-words.txt --rate-limit 50 -d 2
```

## Params
```bash
arjun -u "https://app.$D/api/search" -m GET
x8 -u "https://app.$D/search" -w ~/wordlists/params.txt
```

## Quick wins scan (active — confirm allowed)
```bash
nuclei -l live_urls.txt -rl 40 -t http/exposures/ -t http/misconfiguration/ -t http/takeovers/ -severity medium,high,critical
subzy run --targets subs.txt --hide_fails
```

## XSS quick pass
```bash
cat gf_xss.txt | dalfox pipe --silence
```

## Port scan (confirm allowed)
```bash
naabu -l resolved.txt -top-ports 1000 -rate 500 -silent | httpx -silent -title -sc
```

## OOB listener (blind SSRF/RCE/XXE)
```bash
interactsh-client
```
