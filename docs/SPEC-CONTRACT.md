# The spec contract

`docs/` is the **single source of truth** the agents read and write. It is not documentation *about* the project — it *is* the project's specification, kept honest against the code. The governing rule:

> **A stranger who has never seen the code can rebuild the system from `docs/` alone.**

The contract is the *what*. The *why* — rationale, decisions, gotchas — lives in the agents' memory (`.claude/memory/`), never in `docs/`. Keeping the two separate is what lets the contract stay present-tense and rebuildable.

## The documents

Templates for each live in [`templates/spec/`](../templates/spec/). Use the ones your project needs.

| Doc | Owner agent | Answers |
| --- | --- | --- |
| `PROBLEM-STATEMENT.md` | product-manager | What problem, for whom, why now, and what does success look like? |
| `PRD.md` | product-manager | What are we building, for whom, and when is it "done"? |
| `ARCHITECTURE.md` | architect | What are the components and how do they connect? |
| `TECH-STACK.md` | architect | What technologies, at what pinned versions, and why? |
| `DATA-MODEL.md` | database | What entities exist and how do they relate? |
| `API-SPECIFICATION.md` | backend-developer | What endpoints exist, with what shapes and status codes? |
| `WORKFLOWS.md` | product-manager / backend | What are the state machines and legal transitions? |
| `RBAC.md` | security-auth | Who can do what — the role × action matrix? |
| `UX-SPEC.md` | ux-design | What are the pages, states, tokens, and interactions? |
| `DEPLOYMENT.md` | devops | How is it built, released, and rolled back? |
| `README.md` | documentation | Index + the current counters (tables, endpoints, enums). |

## Two rules that keep it trustworthy

1. **Present tense, no version stamps.** Docs describe *what exists now*, as fact. Never `(v3)`, `v3 added X`, or a changelog inside a doc — git history is the version log. A doc full of "v2 did… v3 changed…" is unreadable within a quarter.
2. **Cross-reference consistency.** A value that appears in more than one doc (a status enum, a role name, an endpoint path) must read *identically* everywhere. When the workflow doc, the data-model doc, and the API doc disagree about the same enum, the contract is broken — regardless of which one matches the code.

## Machine specs are evidence, not prose

If you keep a machine-readable API spec (OpenAPI, GraphQL SDL, proto), it is **generated/authored as code and treated as evidence** during reconciliation — not a doc you hand-edit to match a wish. `API-SPECIFICATION.md` is the human-readable contract; the machine spec is what the code and codegen actually agree on. They must match.

## Bootstrapping it: `/adopt`

A repo enters the framework through [`/adopt`](../.claude/commands/adopt.md), which populates this contract the first time:

- **New build** — it creates the docs from your requirement (text or an attachment).
- **Existing codebase** — it *reverse-engineers* the docs from the code: stack from the manifests, entities from the schema, endpoints from the handlers, and so on — so an inherited project gets a truthful contract before you change anything.

From then on, `/spec-sync` keeps it honest.

## Keeping it in sync: `/spec-sync`

Code moves faster than prose, so drift is the default state, not an exception. The [`/spec-sync`](../.claude/commands/spec-sync.md) command makes reconciliation a routine, low-effort step rather than a dreaded audit:

1. Establishes the branch changeset from git.
2. Reads every doc and asks, per doc: *does this still describe the code?*
3. Posts a **drift report** (grouped by feature) and waits for your confirmation.
4. Applies present-tense, cross-referenced edits.
5. Verifies every endpoint/table/enum in the docs exists in the code.

Run it on the feature branch before merge, and commit the doc updates in the *same* branch as the code. Docs and code that ship together stay together.

## Why this pays off

- **Onboarding** is reading `docs/`, not spelunking the codebase.
- **Agents stay grounded** — they read the contract instead of re-deriving intent every session.
- **Review has a baseline** — the code-review agent checks the diff *against* the contract.
- **The system is rebuildable** — the highest form of documentation is one you could reconstruct the product from.
