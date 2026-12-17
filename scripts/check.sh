#!/bin/bash
# Fast checks that run offline from a fresh clone. No dependencies to install.
# The browser smoke test (test/fixtures) is manual and is not run here.
set -u
cd "$(dirname "$0")/.." || exit 1

failed=()

echo "== Pure function tests"
node test/pure.test.js || failed+=("node test/pure.test.js")

echo "== Userscript parses"
node --check rym-toolkit.user.js || failed+=("node --check rym-toolkit.user.js")

if [ ${#failed[@]} -gt 0 ]; then
  echo
  echo "Failed:"
  printf '  - %s\n' "${failed[@]}"
  exit 1
fi
echo
echo "All checks passed."
