# Security

## Scope

This framework ships **configuration and documentation** — Markdown agents, slash commands, a permission baseline, and templates. It contains no runtime code and executes nothing on its own. The security surface is therefore:

1. **The permission baseline** (`.claude/settings.example.json`) — what tool use it authorizes.
2. **Guidance quality** — the agents must not steer users toward insecure patterns.

## Reporting a vulnerability

If you find a weakness — for example, a permission default that is broader than it should be, or agent guidance that could lead a team to a vulnerable implementation — report it to `<security-contact>`. Do not open a public issue for a security concern.

Please include: the file, the concern, and a concrete scenario in which it causes harm.

## Hardening notes for adopters

- **Least privilege.** Start from the shipped baseline and widen only from evidence. Never blanket-allow write/network/destructive commands. See [docs/ENTERPRISE.md](docs/ENTERPRISE.md#permission-model).
- **Secrets.** The `deny` rules block reading `.env` and `**/secrets/**`. Keep them. The `security-auth` and `code-review` agents treat a hardcoded or logged secret as a P0.
- **Review the review.** The `code-review` agent is a strong first pass, not a replacement for human review of security-sensitive changes.
- **CI secret scanning** should run independently of the agents.
