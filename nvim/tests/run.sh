#!/usr/bin/env bash
# Run every nvim/tests/*_spec.lua in a clean headless Neovim; fail if any fails.
set -uo pipefail

dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
failed=0
for spec in "$dir"/*_spec.lua; do
  if out=$(nvim --headless --clean -l "$spec" 2>&1); then
    printf '✓ %s\n' "$(basename "$spec")"
  else
    printf '✗ %s\n%s\n' "$(basename "$spec")" "$out" | sed '2,$s/^/    /'
    failed=1
  fi
done
exit $failed
