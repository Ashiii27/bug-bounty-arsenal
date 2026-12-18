# 🧠 Using AI Assistants Responsibly

AI can multiply your output — or get you banned for spam. Use it as an assistant, never as an author. See also [ai-era-hunting.md](../00-getting-started/ai-era-hunting.md).

## Good uses (high leverage)
| Task | How |
|---|---|
| **Understand code** | Paste a minified JS bundle / unfamiliar function → "explain what this does, list routes & auth checks" |
| **Map attack surface** | "From this OpenAPI/JS, list endpoints, params, and which look privileged" |
| **Brainstorm** | "Given this checkout flow, what business-logic abuses should I test?" |
| **Payload/encoding help** | "Give WAF-bypass variants for this context" (then *you* test) |
| **Write tooling** | Draft a Nuclei template, a Python PoC, a Burp/Caido script, a regex |
| **Decode/triage** | Explain a stack trace, decode a token, summarize a huge response |
| **Polish reports** | Improve clarity/structure of *your* findings |
| **Learn** | Explain a vuln class, generate practice questions |

## Hard rules
1. **Never submit anything you haven't personally reproduced.** You are accountable for every report.
2. **Verify every claim** — models hallucinate endpoints, CVEs, and "vulnerabilities" that don't exist. Unverified AI reports are the "slop" programs now penalize.
3. **Don't leak program data.** Don't paste confidential scope, tokens, PII, or customer data into third-party AI tools unless the program's policy allows it. Prefer local/self-hosted models for sensitive context.
4. **Respect program AI rules.** Many state how AI-assisted reports are handled; some require disclosure. Read the policy.
5. **No auto-submit pipelines.** Piping a scanner → LLM → submit is how accounts get banned.

## AI as a target (don't miss this)
The other side of AI: the target's own LLM features are attack surface. See [ai-llm-security.md](../04-specialized/ai-llm-security.md) — this is where the growth is.

## Tooling
- Code understanding: any strong coding assistant, locally run models for sensitive code
- LLM red-teaming (for AI targets): [garak](https://github.com/NVIDIA/garak), [PyRIT](https://github.com/Azure/PyRIT), [promptfoo](https://github.com/promptfoo/promptfoo)
- Agents that recon/triage: fine for *your* workflow, but a human reviews before any submission
