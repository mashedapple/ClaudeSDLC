<!-- Keep the framework small and sharp. Every change must earn its place. -->

## What & why

<One or two sentences: what this changes and the problem it solves.>

## Checklist

- [ ] `bash scripts/check.sh` passes locally.
- [ ] No stack hardcoded into a shared agent (stack choices live in a project's `docs/TECH-STACK.md`).
- [ ] Cross-references stay consistent — if the roster, phases, or gates changed, I updated **both** `.claude/agents/orchestrator.md` (invocation table) and `docs/CONCEPTS.md` (phase map).
- [ ] Agents still follow their shape (producers use the standard sections; coordinator/reactive agents are intentionally bespoke — see `docs/AUTHORING-AGENTS.md`).
- [ ] `CHANGELOG.md` updated.
- [ ] No dead prose — the repo still reads end-to-end quickly.

## Method impact

- [ ] This changes a **phase, gate, or handoff** (a significant change — flag for extra review), **or**
- [ ] This is a behavior/wording change within the existing method.
