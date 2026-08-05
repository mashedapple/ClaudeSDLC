# RBAC — `<PROJECT>`

The authorization contract. Enforced **server-side** on every route; the UI may hide controls but must never be the only guard. Deny by default.

## Roles

| Role | Description |
| --- | --- |
| `<admin>` | <full access> |
| `<manager>` | <scoped access> |
| `<operator>` | <limited access> |

## Role × action matrix

| Action / endpoint | `<admin>` | `<manager>` | `<operator>` |
| --- | :---: | :---: | :---: |
| `<view resource>` | ✅ | ✅ | ✅ |
| `<create resource>` | ✅ | ✅ | ❌ |
| `<manage users>` | ✅ | ❌ | ❌ |

## Object-level rules

<Where a role is not enough — e.g. "a user may only edit records within their own site/team." State each rule and the field it keys on.>

> Wrong role → `403`. Cross-account access → `403`, never a leak. The qa agent tests every cell of this matrix.
