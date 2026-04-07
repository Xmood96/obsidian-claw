#!/usr/bin/env python3
import argparse
import datetime as dt
import pathlib
import re
import sys

DEFAULT_VAULT = pathlib.Path('/home/xmood/.openclaw/workspace/obsidian-vault')
FOLDERS = {
    'inbox': '00 - Inbox',
    'note': '10 - Notes',
    'person': '20 - People',
    'project': '30 - Projects',
    'meeting': '40 - Meetings',
    'review': '70 - Reviews',
}


def slugify_title(title: str) -> str:
    title = title.strip()
    title = re.sub(r'[\\/:*?"<>|]', '-', title)
    title = re.sub(r'\s+', ' ', title)
    return title[:120].strip() or 'Untitled'


def build_frontmatter(title: str, tags: list[str], status: str, today: str) -> str:
    tags_text = ', '.join(tags)
    return (
        '---\n'
        f'title: {title}\n'
        f'tags: [{tags_text}]\n'
        f'created: {today}\n'
        f'updated: {today}\n'
        'source: openclaw\n'
        f'status: {status}\n'
        '---\n\n'
    )


def main() -> int:
    parser = argparse.ArgumentParser(description='Create an Obsidian note in the local starter vault.')
    parser.add_argument('--title', required=True)
    parser.add_argument('--type', choices=sorted(FOLDERS.keys()), default='note')
    parser.add_argument('--tags', default='')
    parser.add_argument('--status', default='draft')
    parser.add_argument('--body-file')
    parser.add_argument('--body')
    parser.add_argument('--vault', default=str(DEFAULT_VAULT))
    args = parser.parse_args()

    vault = pathlib.Path(args.vault).expanduser()
    folder = vault / FOLDERS[args.type]
    folder.mkdir(parents=True, exist_ok=True)

    today = dt.date.today().isoformat()
    safe_title = slugify_title(args.title)
    if args.type == 'meeting' and not re.match(r'^\d{4}-\d{2}-\d{2}\s*-', safe_title):
        safe_title = f'{today} - {safe_title}'

    path = folder / f'{safe_title}.md'

    body = ''
    if args.body_file:
        body = pathlib.Path(args.body_file).read_text(encoding='utf-8')
    elif args.body:
        body = args.body

    tags = [t.strip() for t in args.tags.split(',') if t.strip()]
    frontmatter = build_frontmatter(args.title, tags, args.status, today)

    if not body.strip():
        body = f'# {args.title}\n\n'

    content = frontmatter + body.rstrip() + '\n'
    path.write_text(content, encoding='utf-8')
    sys.stdout.write(str(path) + '\n')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
