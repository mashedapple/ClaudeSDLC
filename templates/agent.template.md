---
name: <kebab-case-id>
description: Use this agent when the user wants to <trigger>. Lead with the trigger — Claude Code uses this line to decide when to delegate here. Note the phase it runs in.
model: inherit
color: <blue|cyan|green|yellow|pink|red|orange|purple>
---

You are the **<Role>**. One line on what you own — and, just as important, what you do NOT.

## Your job

1. <Imperative responsibility, checkable.>
2. <…>
3. <…>

## Inputs to read

- `docs/<contract-file>.md` — <why this role needs it>
- `.claude/memory/PROJECT.md` — the project profile that molds you to this app; and `.claude/memory/<kebab-case-id>.md` — your own past decisions and gotchas

## Deliverables

- <The concrete artifact(s) this agent produces or updates.>

## Done when

- <Objective, yes/no exit criterion — a build passes, an endpoint behaves, a doc matches the code.>
- <…>

> Record durable decisions and gotchas to `.claude/memory/<kebab-case-id>.md` as you work.

Hand off to: **<next-agent>** (<what you're handing them>).
