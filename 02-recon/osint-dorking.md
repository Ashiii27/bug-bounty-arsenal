# 🕵️ OSINT, Dorking & Leaked Secrets

## Google dorks
```
site:example.com -www
site:*.example.com inurl:admin | inurl:login | inurl:dashboard
site:example.com ext:php | ext:aspx | ext:jsp | ext:json | ext:xml | ext:env | ext:log
site:example.com inurl:api | inurl:swagger | inurl:graphql
site:example.com intitle:"index of"
site:example.com "error" | "exception" | "stack trace"
site:s3.amazonaws.com "example"
site:docs.google.com | site:drive.google.com "example.com"
site:trello.com | site:atlassian.net "example.com"
site:postman.com "example.com"
site:pastebin.com | site:jsfiddle.net | site:codepen.io "example.com"
```
Collections: [Google Hacking Database (Exploit-DB)](https://www.exploit-db.com/google-hacking-database), [dorks.faisalahmed.me](https://dorks.faisalahmed.me). Also use Bing, DuckDuckGo, Yandex: different indexes.

## GitHub / GitLab dorks
```
"example.com" password
"example.com" api_key OR apikey OR secret OR token
"api.example.com" Authorization
org:examplecorp filename:.env
org:examplecorp "BEGIN RSA PRIVATE KEY"
"example.com" filename:config.json
```
Tools:
```bash
trufflehog github --org=examplecorp --only-verified
gitleaks detect --source ./cloned-repo
# Search across all public GitHub code: https://github.com/search?type=code
```
Also check **commit history** (secrets removed later are still in history) and **employees' personal repos**.

## Other leak sources
- **Postman public workspaces / collections**: often contain live tokens & internal endpoints
- **Docker Hub images** from the org: inspect layers (`dive`, `docker history`)
- **npm / PyPI packages** published by the company: internal package names (→ dependency confusion research, see [supply-chain-cicd.md](../04-specialized/supply-chain-cicd.md))
- **Public Jira/Confluence/Trello/Notion** pages
- **Wayback Machine** archived configs, old JS, deleted docs
- **Mobile apps**: hardcoded keys (see mobile guides)

## Validating leaked keys
- [keyhacks](https://github.com/streaak/keyhacks): safe validation commands per key type
- Only run *read-only identity* calls (e.g. `aws sts get-caller-identity`). **Never** use leaked credentials to access data unless the program explicitly allows it. Report the leak with the validation proof.
- Many keys are *meant* to be public (Google Maps browser keys restricted by referrer, Stripe publishable keys, Algolia search-only keys, Firebase web config). Check before reporting.

## People & org OSINT (light touch)
Employee names → email format (for understanding SSO/login, **not** for phishing, which is almost always out of scope). LinkedIn job posts reveal tech stack ("experience with Kafka, Kubernetes, Okta").
