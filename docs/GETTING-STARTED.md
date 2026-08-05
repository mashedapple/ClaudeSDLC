# Getting started — adopt in an afternoon

This framework is a set of files you copy into a project. There is nothing to install and no runtime.

## Prerequisites

- **[Claude Code](https://claude.com/claude-code)** — CLI, desktop app, or IDE extension. It's the only tool the framework needs, plus access to a Claude model (an Anthropic plan or API key, set up the usual way).
- **A git repository** — new and empty, or an existing codebase — for the project you want to build or extend.
- **A POSIX shell with `bash`** — only to run `scripts/check.sh` if you adopt the self-validator. `python3` is optional; its JSON check skips cleanly when absent.
- **Nothing else.** The framework is Markdown plus a permissions file — no runtime, package manager, or service of its own. *Your project's* stack has its own prerequisites; the architect records them in `docs/TECH-STACK.md` and devops handles them at release.

> Requirements can be plain text **or attachments** — a brief, a PDF, a screenshot, an existing PRD. `/adopt` ingests whatever you give it.

## 1. Drop the framework in

Copy the framework's `.claude/` directory into the root of your project:

```bash
cp -r agentic-sdlc/.claude your-project/.claude
mkdir -p your-project/docs && cp -r agentic-sdlc/templates/spec/* your-project/docs/   # start your spec contract
```

Your project now has:

- `.claude/agents/` — the role agents, discoverable by Claude Code.
- `.claude/commands/` — `/adopt`, `/kickoff`, `/new-feature`, and `/spec-sync`.
- `.claude/memory/` — the agents' memory: the protocol (`README.md`) and the profile stub `/adopt` fills in.
- `docs/` — the spec-contract templates to fill in.

## 2. Set permissions

```bash
cp .claude/settings.example.json .claude/settings.local.json
```

`settings.local.json` is git-ignored and per-developer. Start from least privilege and widen as you go — see [ENTERPRISE.md](ENTERPRISE.md).

## 3. Bootstrap with `/adopt`

The easiest way in — for a **new** *or* an **existing** repo — is one command:

```
/adopt <your requirement, or point me at a brief / PDF / PRD>
```

`/adopt` reads your requirement (text or attachments), detects whether the repo is new or existing, and bootstraps the `docs/` spec contract — **creating** it from the requirement for a new build, or **reverse-engineering** it from the code for an existing one. It also writes `.claude/memory/PROJECT.md` (the profile every agent reads) and then points you at the right build command.

Prefer to seed it by hand? Invoke an agent directly:

> **Prompt:** "Invoke the product-manager agent to draft `docs/PROBLEM-STATEMENT.md` and then `docs/PRD.md` for `<one-line product idea>`. Ask me about anything ambiguous before finalizing."

Then work outward — architect, database, and so on — or let the orchestrator drive.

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
- **Existing codebase?** Run `/adopt` — it reverse-engineers the `docs/` contract from your current code before you add anything new.
- **Agents feel generic?** They read `.claude/memory/PROJECT.md`, the profile `/adopt` writes. Tighten it (conventions, glossary, constraints) and every role sharpens to your app.

Next: [AUTHORING-AGENTS.md](AUTHORING-AGENTS.md) to add or tune a role.
