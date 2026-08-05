# Concepts — the method behind the framework

This framework replaces the single, all-knowing "just build it" prompt with a **team of specialized agents running a real software lifecycle**. The unit of value is not any one agent; it is the *discipline connecting them*.

> **Core insight:** Decompose the SDLC into specialized roles. Run them in dependency order. Enforce a gate between each phase. The result is a build process that is reproducible, auditable, and partially parallelizable — where every agent knows exactly what it owns, what it needs, and when its work is done.

---

## Why not one big prompt

| Single "just build it" prompt | Structured agentic SDLC |
| --- | --- |
| One context handles everything | Specialized context per role — less noise, deeper focus |
| No forcing function for requirements | The PM agent locks scope before a line of code |
| Decisions are implicit, unreviewable | Every agent produces explicit, auditable deliverables |
| No parallel work | Backend, frontend, and security build simultaneously after the data gate |
| "Done" is subjective | Every agent has measurable acceptance criteria |
| Hard to resume or hand off | Any agent can be re-run from its documented inputs |

---

## The six pillars

1. **Roles, not a monolith.** Each agent (`.claude/agents/*.md`) is a focused playbook: mission, inputs, deliverables, and a hard **"Done when."** Its `description` tells Claude Code *when* to invoke it.
2. **Phase gates.** A downstream agent may not start until its upstream **"Done when"** is objectively met. Gates are the method — skipping one to save time is the one move that breaks it.
3. **A living spec contract.** `docs/` is the single source of truth agents read *and* write. Code and docs drift; [`/spec-sync`](SPEC-CONTRACT.md) reconciles them. The rule: *a stranger can rebuild the system from the docs alone.*
4. **Explicit handoffs.** Every agent ends by naming who consumes its output. That is what makes work resumable and parallelizable.
5. **Clarify, don't assume.** When a requirement is ambiguous, an agent asks the user a specific, batched question — *with a recommended default* — instead of guessing. The lifecycle starts from a plain-language requirement and refines it into a confirmed **problem statement** before any solutioning. A wrong assumption caught in Discovery is cheap; the same assumption caught in Verify is not.
6. **Memory.** Every agent reads a shared **project profile** (`.claude/memory/PROJECT.md`) and its own role memory before acting, then writes durable decisions back. A role arrives knowing the stack, the conventions, and the past calls — like an engineer months in, not a stranger you can only brief once. Memory holds the *why* and the *learned*; `docs/` holds the *what*. `/adopt` seeds it; see [the memory protocol](../.claude/memory/README.md).

---

## The phase map

```
Phase 0 ── Orchestration
│   Orchestrator reads the docs, builds the plan, enforces gates. Writes no product code.
│
├── Phase 1 ── Discovery
│       product-manager → confirmed problem statement, validated PRD, prioritized backlog
│       Gate: user confirms the problem; every workflow confirmed; no "TBD" in MVP scope
│
├── Phase 2 ── Design  (parallel)
│       architect  → system design, integration contracts
│       ux-design  → wireframes, component inventory, tokens
│       Gate: both sign off before data work begins
│
├── Phase 3 ── Data
│       database → schema, idempotent migrations, seed, indexes
│       Gate: schema applies cleanly to an empty database
│
├── Phase 4 ── Build  (parallel)
│       backend-developer  → API + contract + typed client codegen
│       frontend-developer → client pages + wiring
│       security-auth      → authn, sessions, RBAC, hardening
│       Gate: all in scope done; the full stack boots
│
├── Phase 4.5 ── Review  (every changeset)
│       code-review → findings by severity; P0/P1 block merge
│       Gate: no P0/P1 open before QA
│
├── Phase 5 ── Verify
│       qa → test plan, e2e, authorization matrix, sign-off
│       Gate: zero P0/P1 defects; every workflow passes
│
└── Phase 6 ── Release
        devops → reproducible build, deploy, health check, runbook
        Gate: artifact deploys; health endpoint returns 200

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
documentation runs continuously alongside every phase.
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

> **Getting a repo in:** `/adopt` brings a new *or existing* codebase under the framework before Discovery. It bootstraps the `docs/` contract — creating it from the requirement for a new build, reverse-engineering it from the code for an existing one — and writes the project profile the agents read.

## The parallelism win

After the **Data** gate, three build agents run at once — the single biggest speed-up in the process:

```
                    ┌─────────────────────┐
                    │   database  ✓        │  (gate: schema verified)
                    └──────────┬──────────┘
             ┌─────────────────┼─────────────────┐
             ▼                 ▼                 ▼
   ┌──────────────────┐ ┌───────────────┐ ┌──────────────────┐
   │ backend-developer│ │ frontend-dev  │ │  security-auth   │
   └────────┬─────────┘ └───────┬───────┘ └────────┬─────────┘
            └──────────────────┼──────────────────┘
                               ▼
                        ┌────────────┐
                        │    qa      │  (needs all three)
                        └─────┬──────┘
                               ▼
                        ┌────────────┐
                        │  devops    │  (needs QA sign-off)
                        └────────────┘
```

---

## Gates, not a waterfall

Phase gates are **not** big-design-up-front. A feature is small, so it flows through all seven phases in one short pass — often minutes, not weeks — and the next feature re-enters at Discovery. The gates aren't stage-freezes; they're **checkpoints that fail fast**: a bad requirement is caught before design, a contract gap before the parallel build, a regression before release. You get waterfall's *rigor of sequence* with agile's *small batch size* — because agents make each pass cheap. The loop, not the line, is the shape:

```
Discovery → … → Release ─┐
   ▲                      │  production feedback, next feature
   └──────────────────────┘  (re-enter via /new-feature)
```

## What this framework is *not*

- **Not a code generator.** It is a process. The agents write code in *your* stack, against *your* contract.
- **Not stack-specific.** The role templates are deliberately technology-neutral; the architect agent picks the stack per project.
- **Not a substitute for judgment.** The gates surface decisions to a human at the cheapest moment to make them.

Next: [GETTING-STARTED.md](GETTING-STARTED.md) to adopt it, or [AUTHORING-AGENTS.md](AUTHORING-AGENTS.md) to extend it.
