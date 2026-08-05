# Enterprise adoption

Notes for rolling this framework out across teams: governance, permissions, security, and change management.

## Permission model

Claude Code gates tool use through `settings.json`. The framework ships `.claude/settings.example.json` as a **least-privilege starting point**.

- **Layering.** Project `.claude/settings.json` (committed, team-wide) → `.claude/settings.local.json` (git-ignored, per-developer). Commit only what every team member should have; keep personal widenings local.
- **Principle.** `allow` only safe, read-only, high-frequency commands (status/diff/log, reading temp dirs). Keep anything that writes, deletes, pushes, or reaches the network behind `ask`. Use `deny` to hard-block reading secrets (`.env`, `**/secrets/**`).
- **Widen from evidence.** Don't pre-authorize broadly. Let agents prompt, then promote the repetitive, provably-safe calls into `allow`. (Claude Code's own permission-tuning helpers make this a review step, not guesswork.)

## Secrets hygiene

- Never commit real secrets. Ship a complete `.env.example` with placeholder values; the real `.env` is git-ignored and `deny`-read.
- The security-auth and code-review agents both fail a changeset that hardcodes or logs a secret — this is a P0.
- CI should scan for committed secrets independently of the agents.

## Agent memory

Agents keep working knowledge in `.claude/memory/` (see its README): a shared `PROJECT.md` profile and per-role decision logs.

- **Commit** `PROJECT.md` and the `<role>.md` files — they are team knowledge, reviewable like any other change.
- **No secrets in memory.** The same `deny`-read rules that protect `.env` apply; a secret in a memory file is a P0, exactly as in code.
- **`CURRENT.md` is ephemeral** — the live build state. Commit it for cross-machine resumability, or git-ignore it.
- **Keep it lean.** Memory is a cache, not an audit log — the audit trail lives in `docs/` and the PR record. Prune stale entries; a bloated profile taxes every agent.

## Automation with hooks

Permissions decide *what an agent may run*; **hooks** let you enforce policy *deterministically*, outside the model's judgment. A hook is a shell command Claude Code runs on an event (before/after a tool, on stop). Because it's code, not a prompt, it can't be talked out of firing — which is exactly what you want for a guardrail.

The framework ships **no active hooks** (they're stack-specific and would fail in a repo that doesn't expect them). Add them per project, in `.claude/settings.json`. Two high-value patterns:

```jsonc
{
  "hooks": {
    // Block a commit that stages an obvious secret — deterministic, not advisory.
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "if git diff --cached | grep -qiE '(api[_-]?key|secret|password|token)[[:space:]]*[:=]'; then echo 'Blocked: possible secret in staged diff' >&2; exit 2; fi"
          }
        ]
      }
    ],
    // After the model edits code, remind it the docs contract may need /spec-sync.
    "Stop": [
      {
        "hooks": [
          { "type": "command", "command": "echo 'Reminder: run /spec-sync before merge if the contract changed.'" }
        ]
      }
    ]
  }
}
```

Adapt the commands to your stack (a typecheck on `PostToolUse`, a lint gate, a test run). Keep hooks fast and idempotent; a slow hook taxes every turn. Treat a hook the same as production code — review it, because it runs automatically with your permissions.

## Governance files

| File | Purpose |
| --- | --- |
| `LICENSE` | Set the license for your org before publishing. The placeholder must be replaced. |
| `CODEOWNERS` | Who reviews changes to the framework itself. |
| `SECURITY.md` | How to report a vulnerability in the framework. |
| `CONTRIBUTING.md` | How teams propose changes to shared agents/commands. |
| `CHANGELOG.md` | Versioned history of the framework (the one place version stamps belong). |
| `scripts/check.sh` | Self-consistency validator — run locally and in CI. |
| `.github/workflows/validate.yml` | Runs `check.sh` on every push and PR. |
| `.github/PULL_REQUEST_TEMPLATE.md` | Enforces the change checklist. |
| `CLAUDE.md` | Orients Claude Code when working *in* the framework repo. |

## Versioning & distribution

- **Version the framework** (SemVer in `CHANGELOG.md`). Agent-behavior changes are minor; a phase/gate redesign is major.
- **Distribute** by copy-in (simplest), a git submodule, or an internal template repo teams fork. Copy-in is recommended: teams *should* tune agents to their stack, and a hard dependency fights that.
- **Upstream improvements** to shared agents flow back through `CONTRIBUTING.md`, reviewed by `CODEOWNERS`.

## Auditability

Every agent produces explicit deliverables and every phase has an objective gate, which gives you an audit trail by construction:

- **Requirements** are in `docs/PRD.md`, not in someone's memory of a prompt.
- **Decisions** are in `docs/ARCHITECTURE.md` with rationale.
- **Review** produces a severity-ranked findings table per changeset.
- **Sign-off** is a QA statement with a covered-criteria list.
- **Release** is a runbook with a tested rollback.

For regulated contexts, keep the `docs/` contract and review/QA reports in the PR record so any change is traceable from requirement → design → code → review → test → release.

## Rollout playbook

1. **Pilot** on one team, one real project. Tune the agent set to your house stack.
2. **Codify** the tuned agents and the permission baseline as your org template.
3. **Measure** before/after: cycle time, review findings caught pre-merge, doc drift at merge.
4. **Scale** by template repo + a short internal enablement doc pointing at [CONCEPTS.md](CONCEPTS.md).

## Human-in-the-loop, always

Gates exist to surface decisions to a person at the cheapest moment. Enterprise use should *keep* the confirmation points — scope sign-off, architecture approval, review before merge, QA before release — rather than tuning them away for speed. The framework's value is the discipline; automation that skips the discipline just produces unreviewed output faster.
