# Contributing

Thanks for improving the framework. It stays valuable only if it stays small and sharp — every addition must earn its place.

## Principles

- **Minimalism is a feature.** A new file must justify itself against the goal: readable end-to-end in ~20 minutes. When in doubt, tighten an existing file instead of adding one.
- **Stack-neutral.** Agents must not hardcode a technology. Stack choices belong in a project's `docs/TECH-STACK.md`, not in the shared agents.
- **The method is the product.** Changes to phases, gates, or handoffs are significant — open an issue and get agreement before a PR.

## Making a change

1. Branch from `main`.
2. Edit the relevant file(s). For agents, follow [docs/AUTHORING-AGENTS.md](docs/AUTHORING-AGENTS.md); keep a testable **"Done when."**
3. If you change the roster, phases, or gates, update **both** `.claude/agents/orchestrator.md` (the invocation table) and `docs/CONCEPTS.md` (the phase map) so they never disagree.
4. Run `bash scripts/check.sh` — it must pass. (CI runs it too.)
5. Add a `CHANGELOG.md` entry.
6. Open a PR; `CODEOWNERS` reviews.

## Definition of done for a framework change

- [ ] `bash scripts/check.sh` passes.
- [ ] No dead prose; every file still reads end-to-end quickly.
- [ ] Cross-references are consistent (roster ⇄ orchestrator table ⇄ phase map).
- [ ] No stack hardcoded into a shared agent.
- [ ] `CHANGELOG.md` updated.

## Reviewing agents

Apply the same bar the `code-review` agent applies to code: one clear owner, trigger-first `description`, path-based inputs, testable exit criteria, explicit handoff.
