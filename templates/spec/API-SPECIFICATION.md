# API specification — `<PROJECT>`

Human-readable API contract. Every endpoint here must exist in the machine-readable spec (`<openapi.yaml / schema.graphql / …>`), which is the source of truth for exact shapes.

## Conventions

- Base path: `<e.g. /api>`
- Auth: <how a request is authenticated>
- Errors: <the error envelope shape and status-code policy>

## Endpoints

### `<Resource>`

| Method | Path | Auth / role | Request | Response | Notes |
| --- | --- | --- | --- | --- | --- |
| GET | `/<resource>` | `<role>` | query params | `<Type>[]` | paginated |
| POST | `/<resource>` | `<role>` | `<CreateBody>` | `<Type>` | |
| PATCH | `/<resource>/:id` | `<role>` | `<UpdateBody>` | `<Type>` | |

### Health

| Method | Path | Auth | Response |
| --- | --- | --- | --- |
| GET | `/<health>` | public | `200` |

> Total endpoints: `<n>` (keep the counter in `README.md` in step).
