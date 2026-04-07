# Recommended Vault Structure

```
vault/
├── 00 - Inbox/          ← Raw captures, unprocessed notes
├── 10 - Atoms/          ← Atomic notes (one idea each)
├── 20 - People/         ← One note per person
├── 30 - Projects/       ← Project logs and MOCs
├── 40 - Meetings/       ← Meeting notes with date prefix
├── 50 - Ideas/          ← Speculative / exploratory thinking
├── 60 - Resources/      ← Books, articles, references
├── 70 - Reviews/        ← Weekly, monthly synthesis notes
├── 80 - Templates/      ← Note templates
└── .obsidian-claw/
    ├── entity-registry.json   ← Auto-maintained by CLI
    └── vault-index.json       ← Cache for fast search
```

## Naming Conventions

| Type | Format | Example |
|------|--------|---------|
| Meeting | `YYYY-MM-DD — Meeting With X.md` | `2025-09-12 — Meeting With Alexei.md` |
| Atom | `Concept Title.md` | `Retention Curve Benchmarks.md` |
| Person | `First Last.md` | `Alexei Petrov.md` |
| Review | `Weekly Review YYYY-WW.md` | `Weekly Review 2025-37.md` |
| Project | `Project Name MOC.md` | `Series A Fundraising MOC.md` |

## Frontmatter Standard

```yaml
---
date: 2025-09-12
type: meeting | atom | person | project | review | resource
tags: []
entities: []
related: []
status: inbox | processed | evergreen
---
```
