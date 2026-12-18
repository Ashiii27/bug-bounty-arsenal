# 📁 Content & Endpoint Discovery

## Crawling
```bash
# katana: modern crawler with JS parsing & headless mode
katana -u https://app.example.com -d 5 -jc -kf all -fx -silent -o katana.txt
katana -u https://app.example.com -headless -jc -silent      # for SPAs

# hakrawler (simple & fast)
echo https://app.example.com | hakrawler -subs -u > hakrawler.txt
```
Authenticated crawling: pass cookies with `-H "Cookie: session=..."`. Better: browse the app manually with Burp/Caido. Your proxy history is the best "crawl".

## Historical URLs
```bash
gau example.com --subs --threads 5 > gau.txt
echo example.com | waybackurls > wayback.txt
waymore -i example.com -mode U -oU waymore.txt     # also pulls archived responses
cat katana.txt gau.txt wayback.txt waymore.txt | uro | sort -u > urls.txt   # uro dedups
```

Mine them:
```bash
# Interesting extensions
grep -Ei '\.(json|xml|conf|config|bak|old|sql|zip|tar|gz|env|log|yml|yaml|txt|pdf|xlsx|docx)(\?|$)' urls.txt

# URLs with parameters, deduped by pattern
grep '=' urls.txt | uro > params.txt

# Group by likely vuln class with gf patterns
cat params.txt | gf ssrf    > gf_ssrf.txt
cat params.txt | gf redirect > gf_redirect.txt
cat params.txt | gf xss     > gf_xss.txt
cat params.txt | gf sqli    > gf_sqli.txt
cat params.txt | gf lfi     > gf_lfi.txt
```

## Directory & file brute force
```bash
# ffuf: the Swiss army knife
ffuf -u https://app.example.com/FUZZ -w ~/wordlists/SecLists/Discovery/Web-Content/raft-medium-directories.txt \
     -mc all -fc 404 -ac -rate 50 -o ffuf.json

# Extensions
ffuf -u https://app.example.com/FUZZ -w words.txt -e .php,.bak,.old,.zip,.json -ac

# Recursive (feroxbuster)
feroxbuster -u https://app.example.com -w raft-medium-words.txt --rate-limit 50 -d 3

# Tech-specific wordlists matter more than size:
#   Spring Boot → actuator paths; IIS → shortname scan (shortscan); PHP/Laravel → .env, telescope, horizon
#   Assetnote wordlists: https://wordlists.assetnote.io
```

**Always use `-ac` (auto-calibrate) or filter by size/words**: many apps return 200 for everything.

## Parameter discovery
```bash
arjun -u https://app.example.com/api/user -m GET -oT arjun.txt
x8 -u "https://app.example.com/search" -w params.txt
paramspider -d example.com
```
In Burp: **Param Miner** extension ("Guess params", "Guess headers").

## 403/401 bypass ideas
- Path tricks: `/admin/`, `/admin/.`, `//admin`, `/%2e/admin`, `/admin;/`, `/admin..;/` (Tomcat/Spring), case changes
- Headers: `X-Original-URL`, `X-Rewrite-URL`, `X-Forwarded-For: 127.0.0.1` (only meaningful if backend trusts it)
- Method change: `GET` → `POST`/`HEAD`/`OPTIONS`
- Different host/IP directly (bypass CDN/WAF), different API version
- Tools: `nomore403`, `byp4xx`, Burp "403 Bypasser" extension

## Spotting API specs
```
/swagger-ui.html /swagger/index.html /api-docs /v2/api-docs /v3/api-docs
/openapi.json /swagger.json /api/swagger.json /redoc /graphql /graphiql /altair
/.well-known/openid-configuration /actuator /actuator/mappings
```
Import found specs into Burp/Postman to enumerate every endpoint.
