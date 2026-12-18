# 📊 Severity & CVSS 4.0

Most platforms use **CVSS** (often 3.1, increasingly **4.0**) or a platform taxonomy (Bugcrowd **VRT**). Know how your program rates, and rate honestly.

## CVSS 4.0 basics
Released by FIRST to improve on 3.1 (finer granularity, less "everything is a 9.8"). Base metrics:
- **Exploitability**: Attack Vector (N/A/L/P), Attack Complexity, **Attack Requirements** (new), Privileges Required, User Interaction (None/Passive/Active — more nuanced in 4.0).
- **Impact**: split into **Vulnerable System** (VC/VI/VA) and **Subsequent System** (SC/SI/SA) confidentiality/integrity/availability.
- Plus optional **Threat** (maturity) and **Environmental** metrics.
- Nomenclature: CVSS-B (base), CVSS-BT, CVSS-BE, CVSS-BTE.

Use the official calculator: <https://www.first.org/cvss/calculator/4-0>. Paste the **vector string** in your report, e.g. `CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N`.

## Rough severity buckets (typical bounty reality)
| Severity | Examples |
|---|---|
| **Critical** | RCE, SQLi with data access, auth bypass to any account, SSRF→cloud creds→infra, mass PII exposure, payment/fund theft |
| **High** | Stored XSS hitting others, IDOR on sensitive data, ATO with some interaction, cross-tenant access, significant business-logic/financial |
| **Medium** | Reflected XSS, CSRF on important actions, IDOR on non-sensitive data, SSRF without reaching internal, info disclosure of moderate data |
| **Low** | Open redirect alone, minor info leak, clickjacking on semi-sensitive actions, verbose errors |
| **Informational / N/A** | Missing headers, SPF/DMARC, self-XSS, version banners, best-practice nits, rate limiting (unless security-relevant) |

## What actually drives payout
- **Impact** (data sensitivity, number of users, financial loss) > bug class label.
- **Attacker prerequisites**: no-auth & no-interaction > authenticated & heavy interaction.
- **Asset tier**: core production > marketing site.
- **Chaining**: a chain's severity is the end impact, not the weakest link.

## Tips
- Match the program's methodology. If they use Bugcrowd VRT, cite the VRT category.
- Justify your rating in words — don't just drop a number.
- Don't inflate. Triagers adjust, and a reputation for accuracy pays off in invites.
