# Data model — `<PROJECT>`

The schema contract. Must match the schema definition and migrations exactly.

## Entities

### `<table>`

| Column | Type | Constraints | Notes |
| --- | --- | --- | --- |
| `id` | `<type>` | PK | |
| `<col>` | `<type>` | <not null / fk / default> | <note> |

- **Indexes:** `<column(s)>` — <the query path it serves>.
- **Relationships:** <fk → parent, referential action e.g. ON DELETE CASCADE>.

## Enums

| Enum | Values |
| --- | --- |
| `<name>` | `<a>`, `<b>`, `<c>` |

> Enum values here must read identically in `WORKFLOWS.md` and `API-SPECIFICATION.md`.

## Seed data

<What the idempotent seed creates — at least one of each role, enough to exercise every workflow branch.>
