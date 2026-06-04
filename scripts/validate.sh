#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skills_dir="$repo_root/skills"
quick_validate="${QUICK_VALIDATE:-$HOME/.codex/skills/.system/skill-creator/scripts/quick_validate.py}"

fail() {
  echo "ERROR: $*" >&2
  exit 1
}

[ -d "$skills_dir" ] || fail "Missing skills directory: $skills_dir"

for skill_dir in "$skills_dir"/*; do
  [ -d "$skill_dir" ] || continue
  skill_name="$(basename "$skill_dir")"
  skill_file="$skill_dir/SKILL.md"

  [ -f "$skill_file" ] || fail "$skill_name missing SKILL.md"
  grep -q "^name: $skill_name$" "$skill_file" || fail "$skill_name SKILL.md name must match directory"
  grep -q "^description:" "$skill_file" || fail "$skill_name missing description"

  if [ -f "$quick_validate" ]; then
    python3 "$quick_validate" "$skill_dir"
  fi
done

if grep -RInE '(/Users/|/home/|token|secret|password|api[_-]?key|finsiot|眉山|太保|古树|172\.16\.)' "$repo_root" \
  --exclude-dir=.git \
  --exclude=README.md \
  --exclude=validate.sh; then
  fail "Potential private or sensitive strings found"
fi

echo "Validation passed."
