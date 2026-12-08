#!/usr/bin/env bash
# Example deterministic check (Rule 5).
# Replace the body with the actual regression this check guards against.
# Exit 0 = pass, non-zero = fail.
set -euo pipefail

EXPECTED="hello"
ACTUAL="$(echo "hello")"

if [ "$ACTUAL" != "$EXPECTED" ]; then
  echo "FAIL: expected '$EXPECTED', got '$ACTUAL'"
  exit 1
fi

echo "PASS"
exit 0
