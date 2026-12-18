# 📝 Writing Reports That Get Paid

A great bug with a bad report gets closed as "need more info" or lowballed. The report is the product you're actually selling.

## Principles
1. **Impact first.** Triagers skim. Lead with what an attacker can do and to whom.
2. **Reproducible by a stranger.** Exact steps, exact requests, exact accounts. No "just XSS the thing."
3. **One bug per report** (unless it's a chain — then show the chain clearly).
4. **Minimal, clean PoC.** Benign proof (`alert(document.domain)`, `id`, a DNS callback), not a data dump.
5. **Professional tone**, even in disputes. Triagers are people with a queue.
6. **No AI slop.** If you used AI, you still verified everything. Unreproducible reports hurt your reputation.

## Structure (see [templates/report-template.md](../templates/report-template.md))
- **Title**: `[Severity] <Vuln> in <feature> at <endpoint> → <impact>` e.g. *"IDOR in invoice export allows any user to read other tenants' invoices (PII)"*
- **Summary**: 2–3 sentences: what, where, impact.
- **Severity & CVSS**: your rating + vector ([severity-cvss.md](severity-cvss.md)).
- **Affected asset/endpoint**: exact URL(s), parameter(s), and that it's in scope.
- **Steps to reproduce**: numbered, copy-pasteable, with the raw requests.
- **Proof of Concept**: screenshots/short video, request/response, the two account IDs used.
- **Impact**: concrete. Who/what data, how many users, prerequisites (auth? interaction?).
- **Remediation**: specific, actionable fix.
- **References**: OWASP/PortSwigger links.

## Writing the impact well
Bad: "This is a critical SSRF." → Good: "An unauthenticated user can make the server request internal URLs; I confirmed reachability of the cloud metadata endpoint (screenshot), which typically exposes instance credentials. This could lead to compromise of the hosting account."

State prerequisites honestly. Overstating gets you downgraded and damages trust; understating loses money. Aim for accurate.

## Good PoC hygiene
- Redact secrets/PII you incidentally saw; tell them you did.
- Use your own test accounts; name them (IDs only).
- Short screen recording for multi-step/chained bugs.
- Include request IDs/timestamps so they can find it in logs.
- If it's intermittent (race condition), say so and give the method (parallel requests).

## After submitting
- Be responsive to triage questions; provide extra detail fast.
- Don't disclose publicly until allowed.
- See [triage-and-disputes.md](triage-and-disputes.md) for duplicates/downgrades.
