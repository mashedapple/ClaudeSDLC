# CLAUDE.md — working in this repo

This repository **is** the Agentic SDLC framework. It ships **configuration and documentation**, not product code: Markdown agents, slash commands, a permission baseline, guide docs, and templates. Nothing here runs at runtime except `scripts/check.sh`.

> The framework practices what it preaches — so this repo is itself governed by the method it defines. When you change it, hold it to its own rules.

## What lives where

| Path | What it is |
| --- | --- |
| `.claude/agents/` | The 12 role agents. The product. |
| `.claude/commands/` | `/adopt`, `/kickoff`, `/new-feature`, `/spec-sync`. |
| `.claude/memory/` | Agent memory — the protocol (README) + the project-profile stub `/adopt` fills in. |
| `.claude/settings.example.json` | Least-privilege permission baseline (copied to `settings.local.json`). |
| `docs/` | The five guide docs (CONCEPTS, GETTING-STARTED, AUTHORING-AGENTS, SPEC-CONTRACT, ENTERPRISE). |
| `templates/` | The agent skeleton + the spec-contract template set adopters copy into *their* `docs/`. |
| `examples/` | A real instantiation the framework was distilled from. |
| `scripts/check.sh` | Self-consistency validator. Run it before you commit. |

## Rules when editing

1. **Verify, don't assume.** After any change, run `bash scripts/check.sh`. It checks agent-name↔filename, that every referenced `docs/*.md` has a template or guide, that all links resolve, and that settings is valid JSON.
2. **The contract equals the instances.** If you change the roster, phases, or gates, update **both** `.claude/agents/orchestrator.md` (the invocation table) and `docs/CONCEPTS.md` (the phase map). They must never disagree.
3. **Stay stack-neutral.** Agents must not hardcode a technology. Stack lives in a project's `docs/TECH-STACK.md`, written by the architect.
4. **Match the agent shape.** Producers use the standard sections (job → inputs → deliverables → done-when → handoff); coordinator/reactive agents (`orchestrator`, `documentation`, `code-review`) are intentionally bespoke. See `docs/AUTHORING-AGENTS.md`.
5. **Minimalism is a feature.** Prefer tightening an existing file to adding one. Log notable changes in `CHANGELOG.md`.

## Don't

- Don't add product/runtime code — this is a config-and-docs repo.
- Don't fill in the intentional placeholders (`LICENSE` stub, `@<framework-maintainers>`, `<security-contact>`) unless asked; they are release-time decisions for the owner.
