# Architecture — `<PROJECT>`

## Overview

<One paragraph: the shape of the system and the flow of a typical request.>

## Component diagram

```
<client> ──▶ <api> ──▶ <data store>
                │
                ▼
           <identity provider>
```

## Package / module map

| Package | Responsibility | Public exports |
| --- | --- | --- |
| `<pkg>` | <what it owns> | <what it exposes> |

## Integration contracts

- **API contract:** <machine-readable spec location — the source of truth>.
- **Auth contract:** <issuer, session vs. token, where secrets live>.
- **Data contract:** <schema location and owning package>.

## Non-functional requirements

| NFR | Target |
| --- | --- |
| Read latency | <e.g. P95 < 500 ms> |
| Logging | <structured, redacted> |
| Security invariant | <e.g. no secret in the client bundle> |

## Key decisions

| Decision | Choice | Rationale |
| --- | --- | --- |
| `<topic>` | <choice> | <why> |
