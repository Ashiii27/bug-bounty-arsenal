# 🤖 Bug Bounty in the AI Era (2026)

The industry changed a lot in 2025–2026. Here's what you need to know to stay effective, and stay welcome.

## What changed

- **Report volume exploded.** Platforms report report volume roughly doubling as people pipe scanners and LLMs straight into submissions. Most of the added volume is noise.
- **Programs pushed back.** Some open-source projects stopped paying bounties or paused programs because maintainers were drowning in low-quality, AI-generated reports (curl's maintainer ending bounty payments in early 2026 is the best-known example). Platforms updated their codes of conduct to address AI-assisted research.
- **Routine bugs are worth less.** When everyone can find reflected XSS on a forgotten subdomain with automation, the price of easy, mid-severity findings falls and duplicates rise.
- **Complex bugs are worth more.** Researcher surveys show hunters moving toward **business logic, access control and chained bugs**, the things that need understanding of the app, not pattern matching.
- **AI is a new attack surface.** Prompt injection, insecure agent tool use, and LLM data leakage are among the fastest-growing report categories. See [ai-llm-security.md](../04-specialized/ai-llm-security.md).

## How to win in this environment

1. **Go deep, not wide.** Pick fewer targets. Understand roles, workflows, money flows and trust boundaries.
2. **Hunt what automation can't:** IDOR across multi-tenant boundaries, workflow/state abuse, race conditions, auth flow logic, chained low-severity issues into high impact.
3. **Use AI as an assistant, not an author:**
   - ✅ Summarize large JS bundles, explain unfamiliar code, draft a Nuclei template, brainstorm attack ideas for a feature, polish report wording
   - ❌ Submit anything you haven't personally reproduced; paste a model's "possible vulnerability" as a finding; invent impact
4. **Every report needs a working, reproducible PoC** and real, demonstrated impact.
5. **Protect target data.** Don't paste confidential program data, tokens or PII into third-party AI tools unless the program allows it.
6. **Learn AI security itself.** It's where the new, less-crowded scope is.

See [05-tools/ai-assisted-hunting.md](../05-tools/ai-assisted-hunting.md) for practical workflows.
