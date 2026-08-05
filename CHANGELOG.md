# Changelog

All notable changes to this framework are recorded here. This is the one place version stamps belong — the docs themselves stay in present tense.

The format follows [Keep a Changelog](https://keepachangelog.com/); versions follow [SemVer](https://semver.org/). For this framework: a change to an agent's behavior is a **minor** bump; a change to the phases, gates, or handoffs is **major**.

## [Unreleased]

### Added
- Initial framework: 12 role agents (orchestrator, product-manager, architect, ux-design, database, backend-developer, frontend-developer, security-auth, qa, devops, documentation, code-review).
- Commands: `/adopt`, `/kickoff`, `/new-feature`, `/spec-sync`.
- Least-privilege permission baseline (`.claude/settings.example.json`).
- Guide docs: CONCEPTS, GETTING-STARTED, AUTHORING-AGENTS, SPEC-CONTRACT, ENTERPRISE.
- Spec-contract templates and an agent skeleton.
- Reference example (`examples/mattrack/`).
- `scripts/check.sh` — self-consistency validator (agent-name↔filename, referenced-doc coverage, link resolution, JSON validity, LICENSE-stub warning).
- CI (`.github/workflows/validate.yml`) that runs the validator on every push and PR.
- `.github/PULL_REQUEST_TEMPLATE.md` enforcing the contributor checklist.
- `CLAUDE.md` orienting Claude Code when working in the framework repo.
- "Automation with hooks" guidance in ENTERPRISE (deterministic guardrails via `.claude/settings.json` hooks).
- "Gates, not a waterfall" framing in CONCEPTS (the pipeline is a fast cycle, not big-design-up-front).
- `/kickoff` command — a requirement-driven entry point that walks a new build from intake → problem statement → PRD → design → build → review → test → release, asking clarifying questions at each gate.
- `docs/PROBLEM-STATEMENT.md` template — the problem-first Discovery artifact the PRD is built from.
- A fifth pillar in CONCEPTS, "Clarify, don't assume."
- `/adopt` command — a one-command front door that brings a **new or existing** repo under the framework: it ingests requirements (text or attachments), bootstraps the `docs/` contract (creating it for a new build, reverse-engineering it from the code for an existing one), writes the project profile, and routes on to `/kickoff` or `/new-feature`.
- Agent memory (`.claude/memory/`) — a short- and long-term memory convention: a shared `PROJECT.md` profile that molds every role to the app, per-role decision logs (`<role>.md`), and a short-term `CURRENT.md` build state. Protocol in `.claude/memory/README.md`; profile stub in `.claude/memory/PROJECT.template.md`.
- A sixth pillar in CONCEPTS, "Memory."
- `scripts/check.sh` now also verifies the agent-memory scaffolding is present.

### Changed
- Fixed the quickstart copy step (`README.md`, `GETTING-STARTED.md`) so the spec templates land in `docs/` even when `docs/` already exists.
- Added a `## Deliverables` section to the producer agents (backend, frontend, security-auth, qa, devops) so instances match the template contract.
- Clarified in `orchestrator.md` that agents depend on *contracts*, not each other's code — the basis for the Phase-4 parallel build.
- Documented the two legitimate agent shapes (producer vs. coordinator/reactor) in `AUTHORING-AGENTS.md`.
- `product-manager` now produces a confirmed problem statement *before* the PRD and treats clarifying questions as a first-class step (ask with a recommended default, never assume). Threaded `PROBLEM-STATEMENT.md` through the documentation agent, `/spec-sync`, and the spec-contract docs.
- Made "clarify, don't assume" an explicit gate behavior in the orchestrator and both commands.
- Every role agent now reads the project profile + its own memory before acting and records durable decisions after — so a role behaves like an engineer who knows the codebase and can be queried directly. Threaded memory through the orchestrator, the agent template, `AUTHORING-AGENTS`, `CONCEPTS`, `SPEC-CONTRACT`, and `ENTERPRISE`.
- Reworked `GETTING-STARTED` prerequisites into a complete list and made `/adopt` the recommended entry point for both new and existing repos.
- Fixed the command roster in `GETTING-STARTED` and `CLAUDE.md`, which had omitted `/kickoff`.
