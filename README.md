# Agentic SDLC

**A minimal, world-class framework for building software with a team of specialized AI agents — not one all-knowing prompt.**

Most agentic coding is a single context asked to do everything at once: gather requirements, design, build, test, and ship, with no forcing functions and a subjective notion of "done." This framework replaces that with the discipline a real engineering team uses — **specialized roles, dependency order, phase gates, and a living spec** — expressed as a handful of [Claude Code](https://claude.com/claude-code) config files you drop into any repo.

There is nothing to install. It is Markdown and a permission file.

---

## The idea in one picture

```
Discovery → Design → Data → Build → Review → Verify → Release
   PM      architect  DB   backend   code-    QA      devops
           ux-design       frontend  review
                           security
   └──gate──┘   └─gate─┘  └─gate─┘  └─gate─┘ └─gate─┘ └─gate─┘

        documentation runs continuously ─────────────▶
```

Each phase is owned by an agent with a hard, testable **"Done when."** A downstream agent can't start until the upstream gate is met. After the Data gate, backend / frontend / security build **in parallel**. The whole thing reads and writes one **spec contract** (`docs/`) that a stranger could rebuild the system from.

Read the full rationale in **[docs/CONCEPTS.md](docs/CONCEPTS.md)**.

---

## What's in here

```
agentic-sdlc/
├── .claude/
│   ├── agents/               12 role agents (orchestrator + PM, architect, ux,
│   │                         database, backend, frontend, security, qa, devops,
│   │                         documentation, code-review)
│   ├── commands/             /adopt · /kickoff · /new-feature · /spec-sync
│   ├── memory/               agent memory — protocol + project-profile stub
│   └── settings.example.json least-privilege permission baseline
├── docs/                     CONCEPTS · GETTING-STARTED · AUTHORING-AGENTS ·
│                             SPEC-CONTRACT · ENTERPRISE
├── templates/                agent skeleton + a full spec-contract template set
├── examples/mattrack/        a real end-to-end instantiation
├── scripts/check.sh          self-consistency validator (run before commit)
├── .github/                  CI that runs the validator + a PR template
└── CLAUDE.md                 orients Claude Code when working in this repo
```

## Quickstart

```bash
# 1. drop the framework into your project
cp -r agentic-sdlc/.claude   your-project/.claude
mkdir -p your-project/docs && cp -r agentic-sdlc/templates/spec/*  your-project/docs/

# 2. set least-privilege permissions
cp your-project/.claude/settings.example.json your-project/.claude/settings.local.json
```

Then, in Claude Code:

```
# onboard this repo — new OR existing — from text or an attached brief / PDF / PRD.
# detects new vs existing, bootstraps docs/, writes the project profile, routes you onward.
/adopt a materials register with approvals and an audit trail

# start a new build from a plain-language requirement
# (problem statement → PRD → design → build → test, clarifying at each gate)
/kickoff a materials register with approvals and an audit trail

# add a feature to an existing system
/new-feature add CSV export to the register, admins only

# keep the docs contract honest before every merge
/spec-sync
```

Full walkthrough: **[docs/GETTING-STARTED.md](docs/GETTING-STARTED.md)**.

---

## Why it holds up in production

- **Auditable by construction** — requirements, decisions, review findings, and QA sign-off are all explicit artifacts, not memories of a chat.
- **Resumable & parallel** — every agent declares its inputs and its handoff, so any role can be re-run and independent roles run at once.
- **Grounded by memory** — each agent reads a shared project profile and its own role memory, so a role behaves like an engineer who knows the codebase — and you can invoke any role and ask it questions.
- **Stack-neutral** — the agents don't hardcode a stack; the architect records it once in `docs/TECH-STACK.md` and everyone builds against it.
- **Least privilege** — ships a safe permission baseline; you widen from evidence, not up front.
- **Self-validating** — `scripts/check.sh` (wired into CI) holds the framework to its own rule: the contract equals the instances.

See **[docs/ENTERPRISE.md](docs/ENTERPRISE.md)** for governance, permissions, and rollout.

## Extending it

Add or tune a role in minutes — copy [`templates/agent.template.md`](templates/agent.template.md) and follow **[docs/AUTHORING-AGENTS.md](docs/AUTHORING-AGENTS.md)**. Not every project needs every agent; delete the ones that don't apply and keep the gates between the phases you run.

## Documentation

| Doc | Read it to… |
| --- | --- |
| [CONCEPTS](docs/CONCEPTS.md) | understand the method and why it beats one big prompt |
| [GETTING-STARTED](docs/GETTING-STARTED.md) | adopt it in an afternoon |
| [AUTHORING-AGENTS](docs/AUTHORING-AGENTS.md) | write or tune a role |
| [SPEC-CONTRACT](docs/SPEC-CONTRACT.md) | run the living-docs pattern and `/spec-sync` |
| [ENTERPRISE](docs/ENTERPRISE.md) | roll it out: governance, permissions, security |

---

## Provenance

Extracted from the agentic-SDLC process used to build a production compliance system. See [`examples/mattrack/`](examples/mattrack/README.md) for the real instantiation the framework was distilled from.

## License

See [LICENSE](LICENSE) — **set this before publishing.**
