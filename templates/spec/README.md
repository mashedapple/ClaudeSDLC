# `<PROJECT>` — spec contract

This directory is the **single source of truth** for `<PROJECT>`. A stranger should be able to rebuild the system from these docs alone. Keep every doc in **present tense** — describe what exists now; git history is the version log. See the framework's `docs/SPEC-CONTRACT.md` for the full rules.

## Index

| Doc | What it answers |
| --- | --- |
| [PROBLEM-STATEMENT.md](PROBLEM-STATEMENT.md) | The problem, who has it, and what success looks like. |
| [PRD.md](PRD.md) | What we're building, for whom, and the acceptance criteria. |
| [ARCHITECTURE.md](ARCHITECTURE.md) | Components and how they connect. |
| [TECH-STACK.md](TECH-STACK.md) | Technologies and pinned versions, with rationale. |
| [DATA-MODEL.md](DATA-MODEL.md) | Entities and relationships. |
| [API-SPECIFICATION.md](API-SPECIFICATION.md) | Endpoints, shapes, and status codes. |
| [WORKFLOWS.md](WORKFLOWS.md) | State machines and legal transitions. |
| [RBAC.md](RBAC.md) | The role × action authorization matrix. |
| [UX-SPEC.md](UX-SPEC.md) | Pages, states, tokens, and interactions. |
| [DEPLOYMENT.md](DEPLOYMENT.md) | Build, release, and rollback. |

## Counters (keep current)

- Tables: `<n>`
- Endpoints: `<n>`
- Status enum values: `<n>`

> Delete any doc your project doesn't need. Run `/spec-sync` on each feature branch to keep these in step with the code.
