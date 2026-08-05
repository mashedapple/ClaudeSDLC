Bring a repository — brand-new or existing — under the Agentic SDLC framework. Ingest the requirements, bootstrap the `docs/` spec contract, write the project profile the agents read, and hand off to the right build command. The argument is the requirement, or a pointer to it: `$ARGUMENTS`.

Requirements may arrive as text in `$ARGUMENTS` **or as attachments / file paths** — a brief, a PDF, a screenshot, an existing PRD. Read whatever the user provided before doing anything else.

> **The one rule that overrides speed:** if anything is ambiguous, ask the user a specific, batched question with a recommended default — then continue. Never bootstrap against a guess.

---

## 0. Set up the framework in this repo

- **Permissions:** if `.claude/settings.local.json` is absent, copy it from `.claude/settings.example.json`.
- **Contract location:** ensure `docs/` exists and holds the spec-contract templates (copy from `templates/spec/` if missing).
- **Memory:** ensure `.claude/memory/` exists.

## 1. Detect the repo type

Inspect the tree — package manifests, source directories, migrations, git history.

- **Greenfield** (no app code yet) → you will *create* the contract from the requirements.
- **Brownfield** (existing app) → you will *reverse-engineer* the contract from the code, then reconcile it with the requirements.

State which mode you're in before proceeding.

## 2. Ingest the requirements

Read `$ARGUMENTS` and every attachment / path the user gave. Restate, in a few lines, the problem and the desired outcome as you understood them. Then ask a batched set of clarifying questions — each with a recommended default — for anything material that's missing (who it's for, the success metric, constraints, must-integrate systems). Proceed once answered.

## 3. Bootstrap the spec contract (`docs/`)

Work doc by doc. **Never clobber content the user wrote** — review it, note drift, fill only the gaps. Keep every doc present-tense and cross-referenced (an enum / role / endpoint reads identically everywhere).

- **Greenfield:** invoke **product-manager** to write `docs/PROBLEM-STATEMENT.md` (solution-free, user-confirmed) and a first `docs/PRD.md`. Leave the design / data / API docs as templates for `/kickoff` to fill.
- **Brownfield:** reverse-engineer from the code, one doc per source of truth:

  | Doc | Read it from |
  | --- | --- |
  | `TECH-STACK.md` | manifests, lockfiles, config |
  | `ARCHITECTURE.md` | directory / package layout, entry points |
  | `DATA-MODEL.md` | schema, migrations, models |
  | `API-SPECIFICATION.md` | route handlers / machine-readable spec |
  | `RBAC.md` | auth guards / role checks in the routes |
  | `WORKFLOWS.md` | state-machine / status logic |
  | `UX-SPEC.md` | pages, routes, components |
  | `DEPLOYMENT.md` | CI, Dockerfile, deploy config |
  | `PROBLEM-STATEMENT.md`, `PRD.md` | the ingested requirements + the behavior you inferred |

  Delete any doc the project genuinely doesn't need (no database → drop `DATA-MODEL.md`).

## 4. Write the project profile (memory)

Create `.claude/memory/PROJECT.md` by filling in `.claude/memory/PROJECT.template.md`: identity, stack summary (→ `docs/TECH-STACK.md`), house conventions (naming, tests, lint, commits), hard constraints, and a glossary. **This is what molds every role agent to this app** — they read it before acting. Confirm it with the user.

## 5. Seed memory

`.claude/memory/` now holds `PROJECT.md`. Role memories (`<role>.md`) and the short-term `CURRENT.md` accrue as agents work — see `.claude/memory/README.md`.

## 6. Route onward

- **Greenfield →** `/kickoff <the requirement>` to build through the phase gates.
- **Brownfield →** `/new-feature <first change>` for the first change; run `/spec-sync` before merge.

---

## Report

Close with: the repo type, which docs were **created** vs **reviewed**, a one-paragraph project-profile summary, anything deferred (and why), and the exact next command to run.
