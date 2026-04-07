---
name: obsidian-claw
description: Convert raw notes, chat transcripts, meeting summaries, article excerpts, and scattered ideas into well-structured Obsidian markdown notes with frontmatter, tasks, summaries, tags, and [[wikilinks]]. Use when working with an Obsidian vault, organizing a second brain, updating an existing note, proposing where a note should live in a vault, extracting entities or action items, or connecting new text to prior notes and knowledge maps.
---

# Obsidian Claw

Turn messy input into clean Obsidian-ready notes.

## Default behavior

- Prefer producing **drop-in markdown** the user can save directly into an Obsidian vault.
- If the vault path or structure is unknown, work in **draft mode** and state assumptions briefly.
- Prefer **updating an existing note** over creating duplicates when the user indicates a note already exists.
- Keep output practical: concise frontmatter, clear headings, useful links, minimal fluff.

## Inputs to handle

Accept:
- raw text
- meeting notes
- chat transcripts
- article summaries
- daily logs
- project updates
- person/company notes
- idea dumps

Extract when useful:
- title candidates
- date/time references
- people, projects, tools, concepts
- decisions
- open questions
- action items
- suggested tags
- likely related notes

## Output contract

Unless the user asks otherwise, generate:

1. Suggested file path
2. Markdown note body
3. Suggested related notes / [[wikilinks]]
4. Optional follow-up notes worth creating

Use this general structure:

```markdown
---
title: ...
tags: []
created: YYYY-MM-DD
updated: YYYY-MM-DD
source: openclaw
status: draft
---

# Title

## Summary

## Key Points

## Tasks
- [ ] ...

## Related
- [[...]]
```

Omit empty sections.

## Vault-aware behavior

If the user provides vault structure, adapt to it.
If not, use the guidance in `references/vault-structure.md`.

Default local vault for this workspace:
- `/home/xmood/.openclaw/workspace/obsidian-vault`

Typical folder suggestions:
- `00 - Inbox/` for quick captures
- `10 - Notes/` for evergreen concept notes and useful knowledge notes
- `20 - People/` for person notes
- `30 - Projects/` for active project notes
- `40 - Meetings/` for dated meeting notes
- `70 - Reviews/` for weekly/monthly synthesis

## Classification rules

Classify new content using simple heuristics:

- Put it in `40 - Meetings/` if it includes a conversation, attendees, or clear discussion outcomes.
- Put it in `30 - Projects/` if it tracks execution, progress, blockers, deliverables, or next actions.
- Put it in `20 - People/` if the primary subject is one person and their context.
- Put it in `10 - Notes/` if it captures a reusable idea, concept, lesson, or reference.
- Put it in `70 - Reviews/` if it summarizes a week, month, or recurring review period.
- Put it in `00 - Inbox/` when uncertain.

When uncertain, say the placement is a suggestion rather than a fact.

## Linking rules

- Create `[[wikilinks]]` only when there is a plausible stable note target.
- Prefer links for:
  - people
  - projects
  - recurring concepts
  - existing notes explicitly mentioned by the user
- Do not overlink every noun.
- If uncertain, add a short `Suggested links:` list instead of forcing inline links.

## Update mode

When asked to update an existing note:
- preserve the user’s structure when possible
- append an `## Update` or merge into the most relevant section
- refresh `updated:` in frontmatter
- avoid rewriting unrelated sections

## Note types

### Meeting note
Use:
- context
- attendees
- decisions
- tasks
- follow-ups

### Project note
Use:
- status
- goals
- current work
- blockers
- next actions

### Person note
Use:
- who they are
- relationship/context
- notable discussions
- follow-ups

### Idea note
Use:
- thesis
- supporting points
- open questions
- possible next experiments

## References

Read these only when needed:
- `references/vault-structure.md` for default foldering and naming
- `references/templates.md` for note patterns
- `references/frontmatter.md` for field guidance

## Arabic-first usage examples

Example prompts this skill should handle well:
- "حوّل هذا النص إلى ملاحظة Obsidian مرتبة"
- "أنشئ لي ملاحظة مشروع من هذا الوصف"
- "استخرج المهام من هذه المحادثة"
- "أنشئ ملاحظة عن شخص قابلته اليوم"
- "حدّث الملاحظة الحالية وأضف آخر المستجدات"
- "اقترح أين أحفظ هذه الملاحظة داخل الـ vault"

## Local helper script

If direct file creation is useful, use:
- `scripts/create_note.py`

Use it to:
- create a note file inside the default local vault
- choose the destination folder by type
- generate a safe filename

## Constraints

- Do not invent prior notes as facts; present uncertain links as suggestions.
- Do not claim vault scanning unless the user actually provided note inventory/content.
- Prefer reversible edits and draft output over destructive rewrites.
- Keep notes readable in plain markdown outside Obsidian too.
