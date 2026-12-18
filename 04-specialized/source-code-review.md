# 🔬 Source Code Review

When the target is open source (or you got source via `.git`/source maps/mobile decompile), reading code finds bugs scanners miss and lets you write airtight reports.

## Where source comes from
- Open-source programs (GitHub/GitLab), the company's public repos
- Exposed `.git` ([git-dumper](https://github.com/arthaud/git-dumper)) or source maps
- Decompiled mobile apps / Electron ([thick-client-electron.md](thick-client-electron.md))
- npm/PyPI packages the org publishes

## Method
1. **Map entry points**: routes/controllers, API handlers, GraphQL resolvers, message/queue consumers, webhooks, CLI, deserializers.
2. **Trace untrusted input → dangerous sinks** (taint tracking in your head or with tools):
   - Sinks: SQL/ORM raw, `exec`/`system`, template render, file ops, `eval`, deserialize, HTTP fetch (SSRF), redirect, HTML render.
3. **Authorization**: find where authz is enforced; look for endpoints that skip the middleware/decorator; compare similar handlers (one checks, one doesn't).
4. **Secrets & config**: committed keys, default creds, debug flags, permissive CORS/CSRF config.
5. **Dependencies**: known-vuln versions (`grype`, `osv-scanner`), risky libraries.
6. **Diff for bugs**: review recent commits/PRs and changelogs — new code = new bugs; security fixes reveal the pattern elsewhere.

## Tools
- [Semgrep](https://semgrep.dev/) (`semgrep --config auto`), [CodeQL](https://codeql.github.com/), language linters
- [osv-scanner](https://github.com/google/osv-scanner), `grype`, `npm audit`, `pip-audit`
- `trufflehog`/`gitleaks` for secrets, `git log -p` for history
- grep for sink functions per language

## Grep starting points
```bash
# JS/Node
grep -rniE "child_process|eval\(|new Function|dangerouslySetInnerHTML|\.raw\(|res\.redirect\(" src/
# Python
grep -rniE "os\.system|subprocess|pickle\.loads|yaml\.load\(|\.format\(|render_template_string|eval\(" .
# Java
grep -rniE "Runtime\.getRuntime|ProcessBuilder|readObject|createQuery\(|setHeader\(" src/
# PHP
grep -rniE "system\(|exec\(|unserialize\(|include \$|eval\(|extract\(" .
```

## Advantage
Code-backed reports (exact file/line + data flow) triage faster and rarely get marked "can't reproduce." This skill also transfers directly to Web3 and competitive audits.
