# 🏢 Asset Discovery (Beyond Subdomains)

For wide-scope programs ("any asset owned by Company"), the best bugs are on assets nobody else found.

## Acquisitions & subsidiaries
- Crunchbase, Wikipedia, company "About"/press pages, SEC filings (10-K lists subsidiaries)
- **Always confirm acquisitions are in scope** before testing. Many programs exclude them for 90+ days after acquisition.

## Root domain discovery
```bash
# Reverse WHOIS (same registrant org/email)
#   whoxy.com, viewdns.info/reversewhois, SecurityTrails
# Shared analytics IDs (Google Analytics / GTM)
#   builtwith.com relationships, https://github.com/Josue87/AnalyticsRelationships
# Same favicon / same TLS cert org
tlsx -l ips.txt -so -silent   # cert subject org
```

## ASNs & IP ranges
```bash
# Find ASNs for an org
asnmap -org "Example Inc" -silent          # ProjectDiscovery
# or: https://bgp.he.net/search?search[search]=Example

# Expand ASN to CIDRs, then to IPs
asnmap -a AS12345 -silent > cidrs.txt
mapcidr -cl cidrs.txt -silent > ips.txt

# Find web services on those IPs (only if IP ranges are in scope)
naabu -list ips.txt -top-ports 1000 -rate 500 -silent -o open_ports.txt
httpx -l open_ports.txt -title -status-code -tech-detect -silent
```
⚠️ Cloud IPs (AWS/GCP/Azure) in a company's range today may belong to someone else tomorrow. Verify ownership before testing.

## Search engines for internet-wide scans
| Engine | Example query |
|---|---|
| [Shodan](https://shodan.io) | `ssl.cert.subject.cn:"example.com"`, `org:"Example Inc"`, `http.favicon.hash:-123456` |
| [Censys](https://search.censys.io) | `services.tls.certificates.leaf_data.subject.organization: "Example Inc"` |
| [FOFA](https://en.fofa.info) | `cert="example.com"` |
| [ZoomEye](https://zoomeye.ai), [Netlas](https://netlas.io), [Hunter](https://hunter.how) | similar |

`uncover` (ProjectDiscovery) queries several at once:
```bash
uncover -q 'ssl:"example.com"' -e shodan,censys,fofa -silent
```

## Cloud assets
```bash
# Bucket name permutations
cloud_enum -k example -k examplecorp -l cloud_enum.txt
# S3 checks (only target-owned buckets!)
aws s3 ls s3://example-backups --no-sign-request
```
- GitHub/JS often leaks bucket names, Firebase URLs (`*.firebaseio.com`), Azure blob (`*.blob.core.windows.net`)
- See [cloud-security.md](../04-specialized/cloud-security.md)

## Mobile apps, extensions, desktop apps
- Find the company's apps on Google Play / App Store → decompile for API hosts and keys ([Android](../04-specialized/mobile-android.md))
- Browser extensions, Electron desktop apps ([thick-client-electron.md](../04-specialized/thick-client-electron.md))

## Code & docs
- GitHub org, employees' public repos, GitLab, Bitbucket, Postman public workspaces, SwaggerHub, npm/PyPI packages published by the company
- See [osint-dorking.md](osint-dorking.md)
