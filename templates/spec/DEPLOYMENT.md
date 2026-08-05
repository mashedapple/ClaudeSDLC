# Deployment — `<PROJECT>`

How `<PROJECT>` is built, released, and rolled back.

## Build

```bash
<install --frozen-lockfile>
<typecheck>
<build>
# Produces: <artifact paths>
```

## Environment

| Variable | Purpose | Example |
| --- | --- | --- |
| `<DATABASE_URL>` | <purpose> | `<placeholder>` |
| `<ISSUER_URL>` | <purpose> | `<placeholder>` |

> Secrets load from the platform secret store. `.env.example` lists every var with placeholder values; the real `.env` is never committed.

## Topology

<Chosen deployment: single VM + reverse proxy / containers / PaaS / Kubernetes. TLS terminates at the edge; the protocol header is forwarded so secure cookies survive.>

## Database lifecycle

- Apply migrations on deploy: `<command>`.
- Backup: `<how>`. Restore: `<how>`.

## Health & observability

- Health endpoint: `GET <path>` → `200`, wired to the load balancer.
- Logs: structured, shipped to `<aggregator>`, no secret/PII leakage.
- Alerts: on health-check failure and error-rate threshold.

## Rollback

<One-command rollback to the previous artifact. Tested.>

## Going-to-production checklist

- [ ] Public URL serves the app over HTTPS.
- [ ] Auth completes end-to-end against the production IdP.
- [ ] Health endpoint returns 200 via the load balancer.
- [ ] Secrets loaded from the store; none committed.
- [ ] Rollback tested.
- [ ] First-admin / bootstrap step documented.
