# obsidian-claw

`obsidian-claw` is a practical OpenClaw skill for turning rough text into clean, structured Obsidian notes.

## What it does

- Creates Obsidian-ready markdown notes
- Suggests where notes should live in the vault
- Extracts tasks, entities, and related links
- Supports update mode for existing notes
- Works well for ideas, meetings, project notes, people notes, and general knowledge capture

## Default local vault

Starter vault path:

```text
/home/xmood/.openclaw/workspace/obsidian-vault
```

## Main scripts

- `scripts/create_note.py` — create a note directly in the vault
- `scripts/import_text.py` — infer note type from raw text and create a note automatically

## Quick usage

### Create a note directly

```bash
python3 skills/obsidian-claw/scripts/create_note.py \
  --title "فكرة مشروع جديدة" \
  --type project \
  --tags "project,idea"
```

### Import raw text and infer note type

```bash
python3 skills/obsidian-claw/scripts/import_text.py \
  --text "اليوم ناقشنا فكرة مشروع جديدة واتفقنا على البدء بنسخة أولية"
```

Use `--dry-run` to preview classification without writing a file.

## Supported note types

- `inbox`
- `note`
- `person`
- `project`
- `meeting`
- `review`

## Suggested OpenClaw install locations

- `~/.openclaw/skills/obsidian-claw`
- `<workspace>/skills/obsidian-claw`

## Repository

GitHub:
- <https://github.com/Xmood96/obsidian-claw>
