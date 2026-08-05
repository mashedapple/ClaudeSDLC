Start a **new build from a plain-language requirement** and carry it through the whole pipeline. The argument is the requirement: `$ARGUMENTS`.

Use this for a greenfield product or a major new capability. (For a change to an existing system, use `/new-feature` instead.) You act as the **orchestrator**: you sequence the agents, enforce every gate, and keep a visible phase status (`pending / in-progress / done / blocked`).

> **The one rule that overrides speed:** at every step, if anything is ambiguous, **ask the user a specific, batched question with a recommended default — then continue.** Never sequence agents against a guess. Questions are cheapest at the earliest gate.

---

## 0. Intake — understand the requirement

Read `$ARGUMENTS`. Before writing anything, ask the user the clarifying questions you need to state the problem well — typically:

- **Who** is this for, and roughly how many users?
- **What problem** does it solve today, and what's the current workaround?
- **What does success look like** — a metric, or an observable outcome?
- **Constraints** — deadline, budget, must-integrate systems, mandated tech, compliance?
- **Scale/shape** — internal tool or customer-facing? Rough data volume?

Batch the questions, offer a sensible default for each, and proceed once answered. If the requirement is already crisp, say what you inferred and confirm it in one question.

## 1. Problem statement (Discovery)

Write `docs/PROBLEM-STATEMENT.md` from the intake — the problem, who has it, current cost, desired outcome, success metrics, constraints, non-goals. Keep it solution-free.

**Gate:** the user confirms this is the right problem, stated correctly.

## 2. PRD (Discovery)

Invoke **product-manager** to turn the problem statement into `docs/PRD.md`: vision, the closed set of workflows, user stories per role, and measurable acceptance criteria. Ask clarifying questions on scope and priorities.

**Gate:** acceptance criteria exist for every MVP item; no `TBD`.

## 3. Design

Invoke **architect** (packages, contracts, stack) and, if there's UI, **ux-design** (wireframes, states) — in parallel. Surface the real forks (stack, data-store, auth model) as clarifying questions with a recommendation.

**Gate:** the API and data contracts are settled before anyone builds.

## 4. Data → Build

Invoke **database** first if there's a schema; let its migration land. Then **backend-developer**, **frontend-developer**, and **security-auth** in parallel, all against the settled contract.

**Gate:** the full stack builds/typechecks and is reachable.

## 5. Review

Invoke **code-review** on the diff. Fix every P0/P1.

**Gate:** no P0/P1 findings open.

## 6. Verify

Invoke **qa**: happy paths, authorization negatives, and every state for new views.

**Gate:** acceptance criteria pass; no P0/P1 defects.

## 7. Release (if in scope)

Invoke **devops**: reproducible build, deploy target, health check, runbook, rollback.

**Gate:** the artifact deploys and the health check passes.

## 8. Reconcile docs

Run **`/spec-sync`** so `docs/` matches the code; commit docs on the same branch.

**Gate:** documentation agent signals "docs green."

---

## Report

Close with: the problem you set out to solve, what shipped, which docs exist, test results, and anything deferred (with a reason). Keep the phase status visible throughout so the user can see where the build is at any moment.
