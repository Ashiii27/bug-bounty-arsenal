# 📜 Wordlists & Payload Collections

Good wordlists matter more than big ones. Context-specific beats raw size.

## Wordlist collections
| Collection | Use |
|---|---|
| **[SecLists](https://github.com/danielmiessler/SecLists)** | The essential multi-purpose set: `Discovery/Web-Content`, `Discovery/DNS`, `Usernames`, `Passwords`, `Fuzzing`, `Payloads`. |
| **[Assetnote Wordlists](https://wordlists.assetnote.io/)** | Best-in-class, data-driven (`best-dns-wordlist.txt`, tech-specific content lists). |
| **[OneListForAll](https://github.com/six2dez/OneListForAll)** | Merged mega content-discovery list. |
| **[n0kovo subdomains](https://github.com/n0kovo/n0kovo_subdomains)** | DNS brute force. |
| **[fuzzdb](https://github.com/fuzzdb-project/fuzzdb)** | Attack patterns & discovery. |
| **[raft-* lists]** (in SecLists) | Reliable dir/file discovery. |
| **[Params: Arjun/paramspider lists, samlists]** | Parameter names. |

## Pick by context
- **Dir/file discovery**: `raft-medium-directories`, Assetnote `httparchive_directories`, tech-specific (Spring → actuator; Laravel → `.env`, telescope).
- **DNS brute**: Assetnote `best-dns-wordlist.txt`, SecLists `subdomains-top1million-*`.
- **Parameters**: `burp-parameter-names.txt`, Assetnote `parameters`.
- **VHosts**: subdomain lists as `Host:` fuzzing.
- **Short/shortname (IIS)**: use `shortscan` then targeted expansion.

## Payloads
| Collection | Use |
|---|---|
| **[PayloadsAllTheThings](https://github.com/swisskyrepo/PayloadsAllTheThings)** | Per-class payloads + methodology (XSS, SQLi, SSRF, SSTI, XXE, etc.). |
| **[PayloadBox](https://github.com/payloadbox)** | Category payload sets. |
| **[SecLists/Fuzzing & Payloads]** | Polyglots, special chars, format strings. |
| **PortSwigger cheat sheets** | [XSS](https://portswigger.net/web-security/cross-site-scripting/cheat-sheet), [SQLi](https://portswigger.net/web-security/sql-injection/cheat-sheet). |
| **[gf-patterns](https://github.com/1ndianl33t/Gf-Patterns)** | Grep URLs by likely vuln. |
| **[Interactsh / OOB]** | Blind payload callbacks. |

## Keeping them handy
- `scripts/install.sh` clones SecLists to `~/wordlists/SecLists` and fetches resolvers.
- Add Assetnote lists manually (large): download the ones you need per engagement.
- Don't commit huge wordlists to this repo; link to sources instead.

## Tips
- Trim lists to the target's stack (don't fuzz PHP paths on a Node app).
- Use `-ac`/size filters with ffuf so you don't drown in false 200s.
- Build a personal "greatest hits" list from paths/params that have paid off.
