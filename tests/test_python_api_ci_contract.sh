#!/usr/bin/env bash
set -euo pipefail

workflow_file="${1:-/Users/max.kryvych/Projects/primetime-dev/.github/.github/workflows/python-api-ci.yml}"

assert_contains() {
  local needle="$1"

  if ! grep -Fq "$needle" "$workflow_file"; then
    echo "Expected workflow to contain: $needle" >&2
    exit 1
  fi
}

assert_contains "make pre-lint"
assert_contains "make lint"
assert_contains "make post-lint"
assert_contains "make pre-test"
assert_contains "make test"
assert_contains "make post-test"
assert_contains "make pre-build"
assert_contains "make build"
assert_contains "make post-build"
assert_contains "Central SAST placeholder"
assert_contains "Central policy management placeholder"

echo "python-api-ci contract looks correct"
