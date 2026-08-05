#!/usr/bin/env bash
#
# check.sh — self-validation for the Agentic SDLC framework.
#
# The framework preaches "the contract equals the instances, verify don't assume."
# This script holds the framework itself to that rule. Run it before every commit
# and in CI. Exits non-zero on any failure.
#
#   Usage:  bash scripts/check.sh
#
set -uo pipefail

# Resolve the framework root (parent of this script's dir) so the script works
# from any CWD.
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

fail=0
pass() { printf '  \033[32mok\033[0m   %s\n' "$1"; }
err()  { printf '  \033[31mFAIL\033[0m %s\n' "$1"; fail=1; }
info() { printf '\n\033[1m%s\033[0m\n' "$1"; }

# 1. Every agent's `name:` frontmatter matches its filename.
info "1. agent name matches filename"
for f in .claude/agents/*.md; do
  b="$(basename "$f" .md)"
  n="$(grep -m1 '^name:' "$f" | sed 's/name:[[:space:]]*//')"
  if [ "$n" = "$b" ]; then pass "$b"; else err "$b has name: '$n'"; fi
done

# 2. Every docs/<NAME>.md referenced by an agent or command exists either as a
#    spec-contract template (templates/spec) or as a framework guide (docs/).
info "2. referenced docs/*.md have a matching template or guide"
refs="$(grep -rhoE 'docs/[A-Za-z0-9-]+\.md' .claude 2>/dev/null | sort -u)"
for ref in $refs; do
  name="$(basename "$ref")"
  if [ -f "templates/spec/$name" ] || [ -f "docs/$name" ]; then
    pass "$ref"
  else
    err "$ref referenced but no templates/spec/$name or docs/$name"
  fi
done

# 3. Every relative markdown link resolves to a file on disk.
# Write broken links to a temp file (not $(...) — a `case` inside command
# substitution confuses the parser), then read it back in THIS shell so err
# sets the failure state (a bare `| while` would lose it in a subshell).
info "3. relative markdown links resolve"
tmp_broken="$(mktemp)"
while IFS= read -r file; do
  dir="$(dirname "$file")"
  grep -oE '\]\(([^)]+)\)' "$file" | sed -E 's/^\]\(//; s/\)$//' | while IFS= read -r link; do
    case "$link" in
      http*|\#*|mailto:*) continue ;;
    esac
    target="${link%%#*}"
    [ -z "$target" ] && continue
    [ -e "$dir/$target" ] || echo "$file -> $link"
  done
done < <(find . -name '*.md' -not -path './node_modules/*') > "$tmp_broken"
if [ -s "$tmp_broken" ]; then
  while IFS= read -r line; do err "broken link: $line"; done < "$tmp_broken"
else
  pass "all relative links resolve"
fi
rm -f "$tmp_broken"

# 4. settings.example.json is valid JSON.
info "4. settings.example.json is valid JSON"
if command -v python3 >/dev/null 2>&1; then
  if python3 -c 'import json,sys; json.load(open(".claude/settings.example.json"))' 2>/dev/null; then
    pass "valid JSON"
  else
    err "settings.example.json is not valid JSON"
  fi
else
  printf '  skip (python3 not found)\n'
fi

# 5. No un-filled release-blocker placeholders remain in the LICENSE.
info "5. LICENSE is not still a stub"
if grep -q '^TODO' LICENSE 2>/dev/null; then
  printf '  \033[33mwarn\033[0m LICENSE is still a stub — set a license before publishing\n'
else
  pass "LICENSE set"
fi

# 6. Agent-memory scaffolding is present (protocol + profile template).
info "6. agent-memory scaffolding present"
if [ -f .claude/memory/README.md ]; then pass ".claude/memory/README.md"; else err ".claude/memory/README.md missing"; fi
if [ -f .claude/memory/PROJECT.template.md ]; then pass ".claude/memory/PROJECT.template.md"; else err ".claude/memory/PROJECT.template.md missing"; fi

echo
if [ "$fail" -ne 0 ]; then
  printf '\033[31mFRAMEWORK CHECK FAILED\033[0m\n'; exit 1
fi
printf '\033[32mframework check passed\033[0m\n'
