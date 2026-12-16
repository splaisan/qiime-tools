#!/bin/bash
# test_shebang.sh
# Check that each shell script in scripts/ starts with a shebang line,
# so that shellcheck knows the shell (rule SC2148). Issue #3.
#
# Stephane Plaisance - VIB Nucleomics Core - 2026-12-16 v1.0
#
# Run from any folder: bash tests/test_shebang.sh
# Exit 0 when all checks pass, 1 when one check fails.

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)" || exit 1
fail=0

for script in "${repo_root}"/scripts/*.sh; do
  name="scripts/$(basename "${script}")"

  if head -n 1 "${script}" | grep -q '^#!'; then
    echo "PASS: ${name} starts with a shebang line"
  else
    echo "FAIL: ${name} does not start with a shebang line"
    fail=1
  fi

  if command -v shellcheck >/dev/null 2>&1; then
    if shellcheck -f gcc "${script}" | grep -q 'SC2148'; then
      echo "FAIL: shellcheck gives SC2148 on ${name}"
      fail=1
    else
      echo "PASS: shellcheck gives no SC2148 on ${name}"
    fi
  else
    echo "SKIP: shellcheck is not installed"
  fi
done

exit "${fail}"
