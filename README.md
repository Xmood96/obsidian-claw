# obsidian-claw

Workspace-local OpenClaw skill for turning rough text into clean Obsidian notes.

## What this version does

- Creates Obsidian-ready markdown notes
- Suggests vault placement
- Extracts tasks, entities, and related links
- Supports update mode for existing notes
- Stays lightweight and usable even without a dedicated CLI

## Default local vault

A starter vault has been prepared at:

`/home/xmood/.openclaw/workspace/obsidian-vault`

This gives the skill a simple default structure for:
- inbox captures
- notes
- people
- projects
- meetings
- reviews
- templates

## Why this fork exists

The upstream repository had a strong concept and documentation, but this workspace version is trimmed into a practical skill that can be used immediately inside OpenClaw.

## Main files

- `SKILL.md`
- `references/vault-structure.md`
- `references/templates.md`
- `references/frontmatter.md`
- `scripts/create_note.py`

## Helper scripts

### 1) Create a note directly

```bash
python3 skills/obsidian-claw/scripts/create_note.py \
  --title "فكرة مشروع جديدة" \
  --type project \
  --tags "project,idea"
```

### 2) Import raw text and infer note type

```bash
python3 skills/obsidian-claw/scripts/import_text.py \
  --text "اليوم ناقشنا فكرة مشروع جديدة واتفقنا على البدء بنسخة أولية"
```

Use `--dry-run` to preview classification without writing a file.

Supported types:
- `inbox`
- `note`
- `person`
- `project`
- `meeting`
- `review`

## GitHub readiness

This workspace copy is now suitable to become a clean Git repository for your own version of `obsidian-claw`.
Recommended next step: initialize git, commit, then push to a repository under your account.
