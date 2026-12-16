#!/usr/bin/env bash
# Validate Compose examples in this repository for common security mistakes.
# Usage: bash scripts/validate.sh [compose-file ...]
# Without arguments, all compose*.yaml / compose*.yml files in the repo root
# are checked. Exits non-zero on the first category of problems found.
set -euo pipefail

cd "$(dirname "$0")/.."

files=("$@")
if [ "${#files[@]}" -eq 0 ]; then
  shopt -s nullglob
  files=(compose*.yaml compose*.yml)
fi

if [ "${#files[@]}" -eq 0 ]; then
  echo "validate: no compose files found, nothing to check."
  exit 0
fi

fail=0
for file in "${files[@]}"; do
  echo "validate: checking $file"

  if grep -Eq '^[[:space:]]*privileged:[[:space:]]*true' "$file"; then
    echo "  ERROR: privileged: true is not allowed" >&2
    fail=1
  fi

  if grep -Eq '0\.0\.0\.0:' "$file"; then
    echo "  ERROR: ports must not bind to 0.0.0.0; use 127.0.0.1 and a reverse proxy" >&2
    fail=1
  fi

  if grep -Eq '^[[:space:]]*image:[[:space:]]*[^[:space:]]+:latest([[:space:]]|$)' "$file" \
     || grep -Eq '^[[:space:]]*image:[[:space:]]*[^[:space:]:]+[[:space:]]*$' "$file"; then
    echo "  ERROR: images must be pinned to a specific tag (not :latest, not untagged)" >&2
    fail=1
  fi

  if grep -Eq '(password|passwd|secret|token|api[_-]?key)[[:space:]]*[:=][[:space:]]*[^$[:space:]][^[:space:]]*' "$file"; then
    echo "  ERROR: possible hard-coded secret; use environment variables from .env" >&2
    fail=1
  fi
done

if [ -f .env ] && git ls-files --error-unmatch .env >/dev/null 2>&1; then
  echo "  ERROR: .env is tracked by Git; remove it and rotate its secrets" >&2
  fail=1
fi

if [ "$fail" -ne 0 ]; then
  echo "validate: FAILED" >&2
  exit 1
fi
echo "validate: OK (${#files[@]} file(s) checked)"
