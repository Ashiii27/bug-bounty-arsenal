# 🧭 The Complete Bug Bounty Workflow

```
 ┌────────────┐   ┌──────────┐   ┌──────────────┐   ┌──────────────┐   ┌───────────┐   ┌──────────┐
 │ 1. Choose  │ → │ 2. Recon │ → │ 3. Map the   │ → │ 4. Hunt (by  │ → │ 5. Prove  │ → │ 6. Report│
 │   target   │   │          │   │    app       │   │  feature)    │   │  impact   │   │ & follow │
 └────────────┘   └──────────┘   └──────────────┘   └──────────────┘   └───────────┘   └──────────┘
        ↑                                                                                     │
        └───────────────────── 7. Monitor for changes & revisit ──────────────────────────────┘
```

## 1. Choose a target
Read the policy fully ([legal-scope-ethics.md](../00-getting-started/legal-scope-ethics.md)). Pick based on scope size, your skills, response times. See [target-selection.md](target-selection.md).

## 2. Recon: find the attack surface
- **Wide scope (`*.target.com`)**: subdomains → live hosts → tech fingerprint → screenshots → interesting ones first. See [02-recon](../02-recon/README.md).
- **Narrow scope (one app)**: skip mass recon; go straight to deep app mapping, JS analysis and content discovery.

Prioritize hosts that look like: `admin`, `internal`, `staging`, `dev`, `api`, `sso`, `vpn`, `jira`, `grafana`, old tech, custom login pages, unusual ports, non-200 responses with interesting titles.

## 3. Map the application
Use the app like a power user with Burp/Caido running. For every feature write down:
- What **roles** exist? (anonymous, user, admin, org owner, member, billing...)
- What **objects** exist? (users, orgs, invoices, files, projects...) and how are they referenced (numeric ID, UUID, slug)?
- What **state transitions** exist? (draft → submitted → approved, free → paid, invited → member)
- Where does **user input flow**? (reflected, stored, rendered in emails/PDFs, passed to other services)
- What **third parties** are involved? (OAuth providers, payment, file storage, AI models)

Template: [templates/app-map-notes.md](../templates/app-map-notes.md).

## 4. Hunt, feature by feature
Don't "test for XSS everywhere." Instead pick a feature and ask *what could go wrong here?* Use the [checklist](web-app-checklist.md).

| Feature | Think about |
|---|---|
| Sign-up / login | Account takeover, enumeration, 2FA bypass, OAuth misconfig, password reset poisoning |
| Profile / settings | IDOR, stored XSS, CSRF, email change without verification |
| Teams / orgs / invites | Privilege escalation, invite reuse, cross-tenant access, removed-user access |
| File upload / import | Stored XSS (SVG/HTML), XXE (DOCX/XLSX/SVG), SSRF (URL import), path traversal, RCE |
| Search / filters / export | SQLi/NoSQLi, IDOR via filter params, CSV injection, mass data exposure |
| Payments / coupons / credits | Race conditions, negative values, currency confusion, replay, logic bypass |
| Webhooks / integrations / "fetch URL" | SSRF, secrets leakage |
| PDF / image generation | SSRF, LFI via HTML-to-PDF, SSTI |
| AI assistants / chatbots | Prompt injection, data exfiltration, tool abuse, cross-user data leaks |
| APIs (mobile, v1/v2) | BOLA/BFLA, mass assignment, old versions with weaker checks |

## 5. Prove impact
- Reproduce cleanly from scratch, ideally twice.
- Escalate responsibly: can reflected XSS steal a CSRF token → change email → ATO? Can SSRF reach cloud metadata (just show you *can*, don't pull real credentials unless allowed)?
- Chain low findings: open redirect + OAuth = token theft; self-XSS + CSRF = stored XSS on victim.
- Stop at minimum proof. See [legal-scope-ethics.md](../00-getting-started/legal-scope-ethics.md).

## 6. Report
Clear title, impact first, exact steps, PoC, remediation. See [06-reporting](../06-reporting/README.md).

## 7. Revisit
Apps change. New features = new bugs. Monitor:
- New subdomains ([07-automation](../07-automation/README.md))
- JS file changes (new endpoints)
- Changelogs, release notes, product blog, mobile app updates
- Program scope updates

## Time allocation (suggestion)

| Activity | % of time |
|---|---|
| Recon & monitoring | 15–25% |
| Manual app understanding & mapping | 25–35% |
| Targeted testing | 35–45% |
| Reporting & follow-up | 5–10% |
