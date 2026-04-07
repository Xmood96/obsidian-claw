# Frontmatter Guidance

Keep frontmatter small and useful.

## Preferred common fields

```yaml
---
title: Example Note
tags: [example]
created: 2026-04-07
updated: 2026-04-07
source: openclaw
status: draft
---
```

## Optional fields

Use only when clearly useful:
- `participants:` for meetings
- `project:` for project-specific notes
- `aliases:` for person/concept notes
- `source_url:` when summarizing an article/page
- `related:` when the user explicitly wants structured backlinks in frontmatter

## Avoid

- huge metadata blocks
- empty arrays for no reason
- custom fields that add no retrieval value
