# Example: MatTrack

This framework was distilled from the process used to build **MatTrack** — a production materials-compliance system (a digital register that tracks physical assets moving in and out of sites, with role-based approval workflows, gate passes, and a full audit trail). This page shows how the abstract roles mapped onto a real product, so the templates read as more than theory.

Treat it as a worked example: the *shape* transfers to any project; the specifics are MatTrack's.

## How the generic roles were instantiated

| Agent | On MatTrack it owned… |
| --- | --- |
| `product-manager` | The 6 workflows as a **Direction × Type matrix** (Incoming/Outgoing × Non-Returnable/Returnable/Bonded); user stories for Admin / Manager / Operator. |
| `architect` | A pnpm monorepo: an SPA, an API server, and shared libs — with types flowing from **one OpenAPI spec → generated validation → generated client hooks**. |
| `ux-design` | Pages (Dashboard, Register, Returnables, Bonded, Activity, Settings), the design tokens, and a full keyboard-shortcut map. |
| `database` | The schema (materials, audit logs, users, sessions, sites, …), idempotent startup migrations, and seed data covering every role. |
| `backend-developer` | The REST API, workflow state-machine advancement, daily-reset gate-pass numbering, and audit writes on every step. |
| `frontend-developer` | The SPA wired to the generated client, skeleton loading states, URL-driven filters, dark/light, and the shortcut system. |
| `security-auth` | OIDC + PKCE, an opaque server-side session cookie (no secret in the browser), and role guards enforced on every route. |
| `qa` | End-to-end passes on all 6 workflows plus the full role × endpoint authorization matrix. |
| `devops` | A single deployable image (frontend + backend), health check, and a documented promotion + rollback path. |
| `documentation` | A `docs/` contract kept in present tense and reconciled with `/spec-sync` on every feature branch. |
| `code-review` | Pre-merge review by severity (P0–Nit), checking correctness, contract conformance, security, and quality. |

## What the example demonstrates

- **The Data gate paid off.** Once the schema was locked, backend, frontend, and security built in parallel against the OpenAPI contract without stepping on each other.
- **The spec contract stayed rebuildable.** New features (multi-site support, a daily-reset gate-pass format, a cancel-and-reissue flow) landed as *contract changes first*, so the docs never lagged the code.
- **"Done when" kept scope honest.** Objective gates — a green build, a 403 for the wrong role, a matching schema — meant "done" was checkable, not a matter of opinion.

## Using this as a starting point

Don't copy MatTrack's stack. Copy its *discipline*: enumerate a closed set of workflows, put shared types behind one contract, lock the data model before parallel build, and reconcile docs on every branch. The generic agents in [`../../.claude/agents/`](../../.claude/agents/) already encode that discipline — point them at your own `docs/` and go.
