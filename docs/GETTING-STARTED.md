# Getting started — adopt in an afternoon

This framework is a set of files you copy into a project. There is nothing to install and no runtime.

## Prerequisites

- [Claude Code](https://claude.com/claude-code) (CLI, desktop, or IDE extension).
- A git repository for the project you want to build or extend.

## 1. Drop the framework in

Copy the framework's `.claude/` directory into the root of your project:

```bash
cp -r agentic-sdlc/.claude your-project/.claude
mkdir -p your-project/docs && cp -r agentic-sdlc/templates/spec/* your-project/docs/   # start your spec contract
```

Your project now has:

- `.claude/agents/` — the role agents, discoverable by Claude Code.
- `.claude/commands/` — `/spec-sync` and `/new-feature`.
- `docs/` — the spec-contract templates to fill in.

## 2. Set permissions

```bash
cp .claude/settings.example.json .claude/settings.local.json
```

`settings.local.json` is git-ignored and per-developer. Start from least privilege and widen as you go — see [ENTERPRISE.md](ENTERPRISE.md).

## 3. Seed the contract

The agents read `docs/` as their source of truth, so fill in at least `docs/PRD.md` before building. You don't have to write it by hand:

> **Prompt:** "Invoke the product-manager agent to draft `docs/PROBLEM-STATEMENT.md` and then `docs/PRD.md` for `<one-line product idea>`. Ask me about anything ambiguous before finalizing."

(Or skip straight to `/kickoff` in the next step — it does the intake and the problem statement for you.)

Repeat outward through the phases — architect, then database, and so on — or let the orchestrator drive.

## 4. Build something

Pick the entry point that matches what you're doing:

**Start from a requirement (new build):**
```
/kickoff a materials register with approvals and an audit trail
```
This begins with a short **intake** — it asks you clarifying questions, writes a confirmed `docs/PROBLEM-STATEMENT.md`, then walks the pipeline (PRD → design → data → build → review → test → release), pausing at every gate.

**Add a feature (existing system):**
```
/new-feature add CSV export to the register, admins only
```

Both enforce the same gates and ask clarifying questions whenever something is ambiguous — neither builds on a guess.

## 5. Keep docs honest

After any non-trivial change, on the feature branch:

```
/spec-sync
```

It posts a drift report, you confirm, and it reconciles `docs/` with the code.

---

## The daily loop

```
/new-feature <what you want>   →   agents build through the gates
        │
        ▼
   review findings, fix P0/P1
        │
        ▼
   /spec-sync   →   commit code + docs together
```

## Common adjustments

- **No database?** Delete `database.md`; the orchestrator skips the Data phase.
- **No UI?** Delete `ux-design.md` and `frontend-developer.md`.
- **Different stack?** Change nothing in the agents — they are stack-neutral. The architect records your stack in `docs/TECH-STACK.md` and everyone builds against it.

Next: [AUTHORING-AGENTS.md](AUTHORING-AGENTS.md) to add or tune a role.
