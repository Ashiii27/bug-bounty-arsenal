# 📝 Note-Taking & Organization

Good notes = more bugs + fewer duplicates of your own work + faster reports.

## Folder structure per target

```
targets/
└── example-program/
    ├── 00-policy.md          # scope, rules, payouts, special headers
    ├── 01-recon/             # tool outputs (subs, live hosts, urls, js)
    ├── 02-app-map.md         # roles, objects, features, flows
    ├── 03-ideas.md           # attack ideas backlog
    ├── 04-tested.md          # what you tested & result (so you don't redo it)
    ├── 05-findings/          # one file per finding, with requests/responses
    └── burp/                 # saved project / exported items
```

`targets/` is in `.gitignore`: **never commit target data to a public repo.**

## Tools
- **Obsidian** (local Markdown, graph view, free): most popular among hunters
- **Notion / Joplin / Logseq**: alternatives
- **Burp/Caido**: use highlights, comments and Organizer to tag interesting requests
- **CherryTree / plain Markdown + git** (private repo)

## What to record for each finding
- Exact request/response (raw), timestamps, accounts used (IDs, not passwords)
- Why it's a bug (expected vs actual behavior)
- Impact hypothesis and what you did to confirm it
- Screenshots / short screen recording

## Ideas backlog
Every time you think "hmm, I wonder if...", write it in `03-ideas.md`. When you're stuck, open the backlog. Many crits start as a weird thing noticed days earlier.

Templates: [templates/app-map-notes.md](../templates/app-map-notes.md), [templates/target-tracker.md](../templates/target-tracker.md)
