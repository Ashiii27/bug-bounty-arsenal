# Contributing

Thanks for helping make this better!

## What's welcome
- New techniques, tools, or resources (with a short explanation of *why* they're useful)
- Fixes for broken links, outdated tools, or incorrect commands
- New Nuclei templates in `templates/` (generic, no target-specific data)
- Improvements to the scripts (keep them portable and scope-aware)

## Rules
1. **No target-specific data.** No real company names tied to unpatched bugs, no leaked secrets, no PII.
2. **No weaponized exploits or malware.** Methodology, detection and testing guidance only.
3. Keep the existing structure and Markdown style (headings, tables, fenced code blocks with a language).
4. Test any script change with `shellcheck` (bash) or `python3 -m py_compile` (Python).
5. One topic per PR, with a clear title.

## Style
- Prefer short sections, tables and checklists over walls of text.
- Every tool entry: name, link, one-line purpose, one example command.
- Every vuln page follows: *What it is → Where to look → How to test → Bypasses → Impact → Fix → References*.
