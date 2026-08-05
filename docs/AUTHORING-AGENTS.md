# Authoring agents

An agent is a Markdown file in `.claude/agents/` with YAML frontmatter and a body. The frontmatter tells Claude Code *when* to use the agent; the body tells it *how* to behave. Keep each one focused — an agent that owns everything owns nothing.

## Anatomy

```markdown
---
name: kebab-case-id            # unique; how you invoke it
description: One or two sentences on WHEN to invoke this agent. Claude Code
             uses this for automatic delegation, so lead with the trigger.
model: inherit                 # inherit | a specific model id
color: cyan                    # UI hint only
---

You are the **Role**. One-line statement of what you own — and what you don't.

## Your job
1. Numbered, imperative responsibilities. Each is checkable.

## Inputs to read
- The docs/ contract files this role consumes.
- `.claude/memory/PROJECT.md` (the project profile) and this role's own `.claude/memory/<name>.md`.

## Done when
- Objective, testable exit criteria. No "looks good."

Hand off to: **next-agent** (what you're giving them).
```

## Two shapes of agent

Most agents are **producers** — they own an artifact and use the standard sections above (job → inputs → deliverables → done-when → handoff). A few are **coordinators or reactors** and legitimately use a different shape:

- `orchestrator` sequences the others — it carries an invocation table instead of inputs/handoff.
- `documentation` reacts to any change — it carries a change→doc mapping instead of a linear job.
- `code-review` evaluates a diff — it carries review dimensions and an output format.

Match the shape to the role. The rules below apply to every agent; the *section list* is the default for producers, not a mandate for the coordinators.

## Memory

Every agent reads two things before acting and writes one after:

- **Reads** `.claude/memory/PROJECT.md` — the shared project profile (stack, conventions, glossary, constraints) that molds the generic role to *this* app — and its own `.claude/memory/<name>.md` of past decisions.
- **Writes** durable decisions and gotchas back to its own `.claude/memory/<name>.md`.

This is how agents stay **stack-neutral** (rule below) yet still behave like engineers who know the project: the app-specific knowledge lives in memory, not baked into the playbook. See [the memory protocol](../.claude/memory/README.md). `/adopt` seeds the profile when a repo first comes under the framework.

## The five rules of a good agent

1. **One clear owner.** Name the single artifact this agent is responsible for. If you can't, split it.
2. **`description` is a trigger, not a summary.** It is how Claude Code decides to delegate. Write "Use this agent when the user wants to …," not "This agent is about ….".
3. **Inputs are paths, not prose.** Point at the exact `docs/` files the agent must read so it grounds itself instead of guessing.
4. **"Done when" is a test.** Every bullet must be answerable yes/no by inspecting the repo — a build succeeds, an endpoint returns 403, a doc matches the schema. Vague criteria produce vague work.
5. **Always hand off.** End by naming who consumes the output. Handoffs are what make the pipeline resumable and parallel.

## Add a new role

1. Copy [`templates/agent.template.md`](../templates/agent.template.md) into `.claude/agents/<name>.md`.
2. Fill in the five sections. Keep it under ~40 lines — density beats length.
3. Place it in the pipeline: add a row to the orchestrator's invocation table (`.claude/agents/orchestrator.md`) with its dependencies and what it runs in parallel with.
4. Update the phase map in [CONCEPTS.md](CONCEPTS.md) if you added a phase.

## Tune an existing role

- Change *behavior* by editing the body; change *when it fires* by editing the `description`.
- Keep agents **stack-neutral**. Stack choices live in `docs/TECH-STACK.md`, written by the architect — not hardcoded into ten agents you'll have to update in lockstep.
- If two agents start editing the same artifact, you have a boundary problem. Redraw the boundary; don't add a coordination rule.

## Anti-patterns

- **The mega-agent.** "Full-stack developer" that owns API, UI, and auth — no focus, no parallelism, no clean handoff.
- **Prose "Done when."** "The API should be robust" can't gate anything.
- **Stack baked into every agent.** Update the contract once, not every playbook.
- **Silent scope creep.** An agent that quietly edits another's files breaks auditability. Hand off instead.
