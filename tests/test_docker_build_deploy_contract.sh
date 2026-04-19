#!/usr/bin/env bash
set -euo pipefail

workflow_file="${1:-/Users/max.kryvych/Projects/primetime-dev/.github/.github/workflows/docker-build-deploy.yml}"

assert_contains() {
	local needle="$1"

	if ! grep -Fq -- "$needle" "$workflow_file"; then
		echo "Expected workflow to contain: $needle" >&2
		exit 1
	fi
}

assert_contains "helm upgrade --install"
assert_contains "--wait"
assert_contains "--timeout 5m"

echo "docker-build-deploy contract looks correct"
