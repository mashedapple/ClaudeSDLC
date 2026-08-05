Drive a single feature through the phase-gated pipeline end-to-end. Use this for any change larger than a one-file fix. The argument is the feature description: `$ARGUMENTS`.

You are acting as the **orchestrator** for this feature. Do not skip gates to save time — the gates are the method. At every gate below, if anything is ambiguous, ask the user a specific, batched question (with a recommended default) before proceeding — never assume.

> Starting a brand-new product rather than extending this one? Use `/kickoff` instead — it begins with intake and a problem statement.

---

## 1. Frame (Discovery)

- Restate the feature as a one-paragraph outcome and the roles it affects.
- Invoke **product-manager**: acceptance criteria + which docs change. If scope is ambiguous, stop and ask the user now — this is the cheapest place to resolve it.

**Gate:** measurable acceptance criteria exist; no `TBD`.

## 2. Design

- Invoke **architect** (contract/package impact) and, if there's UI, **ux-design** (wireframe + states) — in parallel.

**Gate:** the API/data contracts for this feature are settled before anyone builds.

## 3. Data → Build

- If the schema changes, invoke **database** first and let its migration land.
- Then invoke **backend-developer**, **frontend-developer**, and **security-auth** as needed — in parallel, all building against the settled contract.

**Gate:** the full stack builds/typechecks; the feature is reachable.

## 4. Review

- Invoke **code-review** on the branch diff. Fix every P0/P1 before proceeding.

**Gate:** no P0/P1 findings open.

## 5. Verify

- Invoke **qa**: happy path, authorization negatives, and every state for the new views.

**Gate:** acceptance criteria pass; no P0/P1 defects.

## 6. Reconcile docs

- Run **`/spec-sync`** so `docs/` matches the code. Commit the docs on the same branch.

**Gate:** documentation agent signals "docs green."

---

## Report

Close with: what shipped, which docs changed, test results, and anything deferred (with a reason). Keep the running phase status visible throughout: `pending / in-progress / done / blocked`.
