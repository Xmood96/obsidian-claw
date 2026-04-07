# Schemas Reference

## Extracted Note Schema

```json
{
  "raw_input": "string",
  "date": "ISO-8601",
  "atoms": [
    {
      "id": "uuid",
      "title": "string",
      "body": "string",
      "entities": ["string"],
      "tags": ["string"],
      "questions": ["string"],
      "actions": ["string"]
    }
  ],
  "entities": {
    "EntityName": {
      "type": "person | project | org | concept | date | decision",
      "context": "string",
      "confidence": 0.0
    }
  }
}
```

## Entity Registry Schema

```json
{
  "version": "1.0",
  "vault": "string",
  "updated": "ISO-8601",
  "entities": {
    "EntityName": {
      "type": "string",
      "role": "string",
      "appearances": ["note-title"],
      "first_seen": "ISO-8601",
      "last_seen": "ISO-8601",
      "summary": "string",
      "tags": ["string"]
    }
  }
}
```

## Vault Index Schema (for Echo Engine without CLI)

```json
{
  "notes": [
    {
      "title": "string",
      "path": "string",
      "date": "ISO-8601",
      "tags": ["string"],
      "entities": ["string"],
      "summary": "string (first 200 chars)"
    }
  ]
}
```

## Graph Export Schema (JSON/D3)

```json
{
  "nodes": [
    { "id": "note-title", "type": "note|person|concept|project", "date": "ISO-8601" }
  ],
  "links": [
    { "source": "note-a", "target": "note-b", "weight": 1.0, "type": "wikilink|entity|echo" }
  ]
}
```
