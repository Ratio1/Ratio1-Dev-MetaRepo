#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
SCRIPT="$ROOT/scripts/ratio1-meta"

fail() {
  printf 'FAIL: %s\n' "$*" >&2
  exit 1
}

assert_contains() {
  local haystack="$1"
  local needle="$2"
  [[ "$haystack" == *"$needle"* ]] || fail "expected output to contain: $needle"
}

assert_not_contains() {
  local haystack="$1"
  local needle="$2"
  [[ "$haystack" != *"$needle"* ]] || fail "expected output not to contain: $needle"
}

[[ -x "$SCRIPT" ]] || fail "missing executable helper at scripts/ratio1-meta"

help_output="$("$SCRIPT" help)"
assert_contains "$help_output" "init-public"
assert_contains "$help_output" "sync-urls"
assert_contains "$help_output" "update-to-recorded"

public_output="$("$SCRIPT" --dry-run init-public)"
assert_contains "$public_output" "git submodule update --init --recursive --"
assert_contains "$public_output" "core-components/ratio1_sdk"
assert_contains "$public_output" "core-components/edge_node"
assert_contains "$public_output" "core-components/naeural_core"
assert_contains "$public_output" "core-components/edge-sdk-ts"
assert_contains "$public_output" "applications/services-monitor"
assert_contains "$public_output" "applications/ratio1-explorer"
assert_not_contains "$public_output" " components/ratio1_sdk"
assert_not_contains "$public_output" "private-components"

sync_output="$("$SCRIPT" --dry-run sync-urls)"
assert_contains "$sync_output" "git submodule sync --recursive --"
assert_contains "$sync_output" "core-components/edge_node"
assert_contains "$sync_output" "applications/ratio1-explorer"
assert_not_contains "$sync_output" " components/edge_node"
assert_not_contains "$sync_output" "private-components"

private_output="$("$SCRIPT" --dry-run init-private)"
assert_contains "$private_output" "git clone git@github.com:Ratio1/deeploy-dapp.git private-components/deeploy-dapp"
assert_contains "$private_output" "git clone git@github.com:Ratio1/RedMesh-Navigator.git private-components/RedMesh-Navigator"
assert_not_contains "$private_output" "git submodule"

rights_output="$("$SCRIPT" --dry-run rights public)"
assert_contains "$rights_output" "read access check"
assert_contains "$rights_output" "push access is not proven"
assert_contains "$rights_output" "git ls-remote --exit-code https://github.com/Ratio1/ratio1_sdk.git HEAD"

printf 'ratio1-meta helper contract tests passed\n'
