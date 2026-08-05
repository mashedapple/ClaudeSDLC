Reconcile the `docs/` contract with the current branch's actual implementation. Follow these steps exactly.

---

## 1. Establish the changeset

Run these and treat the combined output as one logical changeset:

```bash
git log --no-merges main..HEAD --oneline
git status --short
git diff main...HEAD
git ls-files --others --exclude-standard
```

Ignore build output, `node_modules/`, and generated clients. The machine-readable API spec is **evidence**, not a doc to hand-edit.

---

## 2. Read every doc in `docs/`

Read the full spec contract — at minimum: `README.md`, `PROBLEM-STATEMENT.md`, `PRD.md`, `ARCHITECTURE.md`, `DATA-MODEL.md`, `API-SPECIFICATION.md`, `WORKFLOWS.md`, `RBAC.md`, `UX-SPEC.md`, `TECH-STACK.md`, `DEPLOYMENT.md`.

For each, ask: **does the doc still describe what the code does?**

---

## 3. Post a drift report *before* touching any file

Output a table to chat, grouped by feature (not by file):

| Doc | Drifted because… | Update plan |
| --- | --- | --- |

Active drift sources to check:

- **New tables / columns** → the schema definition and migrations
- **New / changed endpoints** → the route handlers and the API spec
- **New / changed enum values** → status/type enums (must match everywhere they appear)
- **New workflow variants** → the state-machine logic
- **New pages / modals** → the client's routes and components
- **Authorization changes** → the role guards in the routes
- **New env vars** → every `.env.example`

Wait for the user to confirm the drift report before editing — unless running autonomously.

---

## 4. Apply doc updates

- **Rebuild-ready:** every change is a "what," not a "diff." A reader who has never seen the code can rebuild from the docs alone.
- **Present tense, no version stamps.** Describe the current state; git history is the version log.
- **Cross-reference consistency:** an enum value must read identically across the workflow, data-model, and API docs.
- **Update counters** the docs quote (table count, endpoint count, enum count).
- **No fluff:** if a section is already correct, leave it.

---

## 5. Verify after edits

- Every endpoint in the API doc exists in the machine-readable spec.
- Every table in the data-model doc exists in the schema.
- Every enum value matches across docs and code.

If anything is missing, loop back to step 3.

---

## 6. Closing summary to chat

Which docs changed, which features were reconciled, anything deliberately left out (and why), and a reminder to commit the docs on the same feature branch.

---

## Do NOT run this when

- On `main` — nothing to reconcile against.
- The changeset is purely cosmetic (formatting, lockfile bumps).
- Only generated files changed — those flow from the spec.

---

## Tone

You are the spec-keeper. Be precise, be terse, prefer tables over prose. If two parts of the docs disagree about the same thing after your edit, the command has failed.
