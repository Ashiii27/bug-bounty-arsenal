# ⚖️ Legal, Scope & Ethics

Breaking these rules is the fastest way to lose your account, your bounty, or face legal action. Learn them before you send a single request.

## Reading a program policy: checklist

- [ ] **In-scope assets**: exact domains, wildcards, apps, IP ranges, repos
- [ ] **Out-of-scope assets**: often third-party services, marketing sites, acquisitions, staging
- [ ] **Out-of-scope vulnerability types**: e.g. self-XSS, missing headers, rate limiting, clickjacking on non-sensitive pages, SPF/DMARC, version disclosure
- [ ] **Testing restrictions**: no DoS, no social engineering, no physical, rate limits (e.g. "max 5 req/s"), required headers (e.g. `X-Bug-Bounty: <username>`), required test accounts/emails (e.g. `@wearehackerone.com`)
- [ ] **Safe harbor** statement: what you're protected for
- [ ] **Disclosure policy**: can you publish after fix? Needs permission?
- [ ] **Reward table** and how severity is decided (CVSS, VRT, custom)
- [ ] **Duplicate & AI-generated report rules**

## Golden rules

1. **Only test in-scope assets.** If unsure, ask the program before testing.
2. **Use your own accounts.** Create two (attacker + victim) for access control testing. Never touch real users' data.
3. **Minimum necessary access.** Prove impact with the smallest read possible (e.g. read *one* record, show its ID, stop). Don't dump databases.
4. **No destructive actions.** No deleting data, no mass account changes, no DoS, no spam.
5. **Rate-limit yourself.** Throttle all tools (`-rl`, `-t`, `--delay`). Don't slow down production.
6. **If you hit sensitive data or a system compromise, stop** and report immediately.
7. **Don't pivot.** Found RCE? Prove it with a harmless command (`id`, `hostname`) and stop. Don't explore the internal network unless explicitly allowed.
8. **Confidentiality.** Don't disclose before the program allows it. No tweeting "found a crit on X" with details.
9. **Never extort.** "Pay me or I publish" is a crime, not a negotiation.
10. **Respect AI-report rules.** Many programs ban or penalize unverified AI-generated reports. You are accountable for everything you submit.

## Grey areas: ask first

- Third-party SaaS used by the target (Zendesk, Salesforce, S3 buckets owned by a vendor)
- Newly acquired companies not yet listed
- Leaked credentials you found on GitHub: report them; **never log in with them** unless the program explicitly allows it
- Subdomain takeover: claim the resource with a harmless proof page; don't host anything else
- Social engineering / phishing employees: almost always out of scope

## Legal frameworks (not legal advice)

| Region | Key law |
|---|---|
| USA | Computer Fraud and Abuse Act (CFAA); DOJ 2022 policy on good-faith security research |
| UK | Computer Misuse Act 1990 |
| India | Information Technology Act 2000 (Sections 43, 66) |
| EU | National implementations of Directive 2013/40/EU; NIS2 encourages coordinated disclosure |

Safe harbor reduces risk but does not override law. When in doubt, don't.

## Resources
- [disclose.io: safe harbor & program terms](https://disclose.io)
- [HackerOne Disclosure Guidelines](https://www.hackerone.com/disclosure-guidelines)
- [Bugcrowd Code of Conduct](https://www.bugcrowd.com/resources/essentials/code-of-conduct/)
