#!/usr/bin/env python3
import argparse
import datetime as dt
import pathlib
import re
import subprocess
import sys

BASE_DIR = pathlib.Path('/home/xmood/.openclaw/workspace/skills/obsidian-claw/scripts')
CREATE_SCRIPT = BASE_DIR / 'create_note.py'

KEYWORDS = {
    'meeting': ['اجتماع', 'مقابلة', 'meeting', 'call', 'discussion', 'ناقشنا', 'اتفقنا'],
    'project': ['project', 'مشروع', 'خطة', 'تنفيذ', 'مهمة', 'milestone', 'blocker'],
    'person': ['شخص', 'تواصلت مع', 'قابلت', 'تعرفت على', 'مهندس', 'مدير'],
    'review': ['مراجعة', 'أسبوع', 'شهري', 'review', 'retrospective'],
}


def detect_type(text: str) -> str:
    lowered = text.lower()
    scores = {k: 0 for k in KEYWORDS}
    for kind, words in KEYWORDS.items():
        for word in words:
            if word.lower() in lowered:
                scores[kind] += 1
    best_kind = max(scores, key=scores.get)
    return best_kind if scores[best_kind] > 0 else 'note'


def infer_title(text: str, note_type: str) -> str:
    lines = [line.strip(' -#\t') for line in text.splitlines() if line.strip()]
    if lines:
        first = lines[0]
        if len(first) <= 80:
            return first
        return first[:77].rstrip() + '...'
    today = dt.date.today().isoformat()
    defaults = {
        'meeting': f'{today} - Meeting Note',
        'project': 'Project Note',
        'person': 'Person Note',
        'review': 'Weekly Review',
        'note': 'New Note',
    }
    return defaults.get(note_type, 'New Note')


def extract_tasks(text: str) -> list[str]:
    tasks = []
    for line in text.splitlines():
        stripped = line.strip()
        if not stripped:
            continue
        if stripped.startswith(('- [ ]', '* [ ]')):
            tasks.append(re.sub(r'^[-*]\s*\[ \]\s*', '', stripped))
            continue
        if any(marker in stripped.lower() for marker in ['todo', 'task', 'action', 'المهام', 'مطلوب', 'يجب']):
            tasks.append(stripped)
    return tasks[:10]


def infer_tags(text: str, note_type: str) -> list[str]:
    tags = [note_type]
    lowered = text.lower()
    if 'obsidian' in lowered:
        tags.append('obsidian')
    if 'openclaw' in lowered:
        tags.append('openclaw')
    if 'فكرة' in text or 'idea' in lowered:
        tags.append('idea')
    if 'محمد' in text:
        tags.append('personal')
    return list(dict.fromkeys(tags))


def build_body(title: str, text: str, tasks: list[str]) -> str:
    sections = [f'# {title}', '', '## Summary', text.strip(), '']
    if tasks:
        sections.extend(['## Tasks'])
        sections.extend([f'- [ ] {task}' for task in tasks])
        sections.append('')
    return '\n'.join(sections).rstrip() + '\n'


def main() -> int:
    parser = argparse.ArgumentParser(description='Infer note metadata from raw text and create an Obsidian note.')
    parser.add_argument('--input-file')
    parser.add_argument('--text')
    parser.add_argument('--title')
    parser.add_argument('--type', choices=['inbox', 'note', 'person', 'project', 'meeting', 'review'])
    parser.add_argument('--dry-run', action='store_true')
    args = parser.parse_args()

    if args.input_file:
        text = pathlib.Path(args.input_file).read_text(encoding='utf-8')
    elif args.text:
        text = args.text
    else:
        print('Provide --text or --input-file', file=sys.stderr)
        return 1

    note_type = args.type or detect_type(text)
    title = args.title or infer_title(text, note_type)
    tasks = extract_tasks(text)
    tags = infer_tags(text, note_type)
    body = build_body(title, text, tasks)

    if args.dry_run:
        print(f'type={note_type}')
        print(f'title={title}')
        print(f'tags={tags}')
        print('---')
        print(body)
        return 0

    cmd = [
        sys.executable,
        str(CREATE_SCRIPT),
        '--title', title,
        '--type', note_type,
        '--tags', ','.join(tags),
        '--body', body,
    ]
    result = subprocess.run(cmd, check=False, capture_output=True, text=True)
    sys.stdout.write(result.stdout)
    sys.stderr.write(result.stderr)
    return result.returncode


if __name__ == '__main__':
    raise SystemExit(main())
