# 🔗 Supply Chain & CI/CD

**A03 (Software Supply Chain Failures) is new to OWASP Top 10:2025** — reflecting real attacks on how software is built and delivered.

## Dependency confusion
If an org uses internal package names (`@examplecorp/utils`, `examplecorp-internal-lib`) not published publicly, an attacker may publish a malicious package with the **same name + higher version** to the public registry; the build may pull the public one.
- **Find internal names**: `package.json`/`package-lock.json`, `requirements.txt`, `pom.xml`, `.npmrc`, leaked in JS, GitHub, Docker images, error logs.
- **Prove safely**: register the name and have the package perform a **benign DNS/HTTP callback** (no destructive payload) to demonstrate it would execute in their environment. Follow the program's rules; many have specific guidance. Report immediately; don't ship real payloads.

## Typosquatting / malicious packages
Report malicious lookalikes of the org's packages, or the org depending on an abandoned/hijackable package.

## CI/CD & build pipeline
- **Public CI configs** (`.github/workflows`, `.gitlab-ci.yml`, Jenkinsfile, CircleCI) leaking secrets or showing injectable steps.
- **GitHub Actions**:
  - `pull_request_target` + checkout of PR code + secrets → PR-based code execution/secret theft.
  - Script injection via untrusted `${{ github.event.* }}` (issue titles, branch names) into `run:` steps.
  - Overly broad `GITHUB_TOKEN` permissions, self-hosted runner abuse, cache poisoning.
  - Unpinned third-party actions (`@main` instead of SHA).
- **Exposed registries/artifacts**: public Docker images with secrets in layers (`dive`, `docker history`), public npm/PyPI packages from the org, exposed `.git` → source & CI secrets.
- **Build provenance**: missing signing/SLSA, mutable tags.

## Secrets everywhere
GitHub (incl. commit history, gists, forks), Docker layers, CI logs, public S3, Postman. Validate read-only ([osint-dorking.md](../02-recon/osint-dorking.md)).

## Tooling
`trufflehog`, `gitleaks`, [confused](https://github.com/visma-prodsec/confused) (dependency confusion), [octoscan](https://github.com/synacktiv/octoscan)/`zizmor` (GitHub Actions static analysis), `dive` (Docker layers), `syft`/`grype` (SBOM/vulns).

## Impact
Code execution in build/prod, secret theft, org-wide compromise. Often Critical — but **follow program scope/rules precisely**, this area is sensitive.

## Fix
Scoped registries + namespace reservation, pin dependencies & actions by hash, least-privilege CI tokens, no untrusted input in run steps, secret scanning, signed/provenanced builds.
