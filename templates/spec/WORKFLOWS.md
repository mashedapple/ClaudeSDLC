# Workflows — `<PROJECT>`

The state machines the system enforces. Status values must match the enums in `DATA-MODEL.md`.

## `<Workflow name>`

**Statuses:** `<created>` → `<in_progress>` → `<done>` (and terminal branches, e.g. `<cancelled>`).

```
<created> ──▶ <in_progress> ──▶ <done>
    │
    └──▶ <cancelled>
```

| From | To | Allowed for role | Guard / side effect |
| --- | --- | --- | --- |
| `<created>` | `<in_progress>` | `<role>` | <validation; writes audit record> |
| `<in_progress>` | `<done>` | `<role>` | <…> |

- **Illegal transitions** are rejected server-side (not merely hidden in the UI).
- **Every transition** writes an audit record (who / what / when).

> Repeat one block per workflow. The set here must equal the workflow set in `PRD.md`.
