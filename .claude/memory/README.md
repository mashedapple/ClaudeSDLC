# Agent memory

This directory is the agents' **memory** — the working knowledge that makes each role behave like an engineer who has been on the project for months, not a stranger seeing it for the first time. The agents create and maintain it; you rarely edit it by hand.

> **Memory is not the contract.** `docs/` is the *external* spec — present-tense, rebuild-from-scratch truth (see `docs/SPEC-CONTRACT.md`). Memory is the *internal* "why" and "what we learned": rationale, conventions, gotchas, and the live state of the build in flight. Rationale and history belong here; they must never leak into `docs/`.

## Two tiers

**Long-term** — persists across sessions, committed as team knowledge:

- `PROJECT.md` — the **project profile**. One file, read by every agent: what the app is, its stack (a pointer to `docs/TECH-STACK.md`), house conventions (naming, test framework, directory layout), hard constraints, and a glossary. This is what **molds the generic role agents to *your* app** — without editing them. Written by `/adopt`; refined by any agent that learns something durable.
- `<role>.md` — one file per role (`architect.md`, `backend-developer.md`, …). That role's accumulated decisions, the reasoning behind them, and the gotchas future invocations should recall. Created lazily, the first time a role learns something worth keeping.

**Short-term** — the current build only:

- `CURRENT.md` — the orchestrator's live working state: the plan, per-agent status (`pending / in-progress / done / blocked`), and open questions. Rewritten each build; archive or clear it when the build completes.

## The protocol every agent follows

1. **Read first.** At the start of an invocation, read `PROJECT.md` and your own `<role>.md`. Ground yourself in what the project is and what you already decided — don't re-derive it.
2. **Append last.** When you make a durable decision or hit a non-obvious gotcha, record it in your `<role>.md`. Hand-offs go to the *next* agent; lessons go to *your own* memory.
3. **Keep it small.** Memory is a cache, not a log — one fact per entry, newest-relevant kept. Delete what is now wrong or already captured in `docs/`. A memory file nobody can skim in a minute has failed its job.

## Asking an agent a question

Because each role reads the profile and its own memory before answering, you can invoke any agent directly and ask — *"architect, why is auth a server-side session?"* — and get an answer grounded in the project's real decisions, not a guess.

## What to commit

Commit `PROJECT.md` and the `<role>.md` files — they are shared team knowledge. Keep secrets out (the same `deny`-read rules that protect `.env` apply here). `CURRENT.md` is ephemeral; commit it if you want a build to be resumable across machines, or git-ignore it.
