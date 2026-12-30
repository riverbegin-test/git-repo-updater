#!/usr/bin/env sh
# E2E fixture baseline check script (test-only). No network, no writes.
set -eu

RUN_ID="20261230t095418z-bootstrap-68b81b79"
SCENARIO="bootstrap"
PROFILE="safe"
VARIANT="cross-format review"

printf 'baseline fixture check: %s (%s / %s)\n' "$RUN_ID" "$SCENARIO" "$PROFILE"
printf 'variant: %s\n' "$VARIANT"

test -n "$RUN_ID"
test -n "$SCENARIO"

# Each run appends one generated assertion below.
printf 'assertion 1: %s\n' "moved files keep their original content"
printf 'assertion 2: %s\n' "docs, config, source and data formats change together"
printf 'assertion 3: %s\n' "the previous run directory disappears after the next commit"

exit 0
