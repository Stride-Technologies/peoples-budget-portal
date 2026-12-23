#!/usr/bin/env bash
# One entry point for "is this code fine?". It changes no files: lint runs
# without --fix (the pre-commit hook is where fixes are applied).
#   scripts/check.sh          lint, types and both test suites
#   scripts/check.sh --fast   lint and types only
set -euo pipefail
cd "$(dirname "$0")/.."

pnpm --filter api exec eslint "{src,apps,libs,test}/**/*.ts"
pnpm --filter client lint
pnpm --filter api exec tsc --noEmit
pnpm --filter client exec tsc --noEmit
[ "${1:-}" = "--fast" ] && exit 0

pnpm --filter api test
pnpm --filter client test
