<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: ".github/workflows/\*\*"

# Workflow Instructions

## Testing Workflows

Every action needs three test workflows:

1. **test-validate.yaml** — Syntax/validation, no external dependencies
2. **test-build.yaml** — Full integration with real resources
3. **test-error-handling.yaml** — Failure scenarios, cleanup verification

## Standards

- Pin all actions to SHA with version comment
- `set -euo pipefail` in all bash steps
- `workflow_dispatch` trigger for manual debugging
- `timeout-minutes` on all jobs
- Resource cleanup with `if: always()`
- `$GITHUB_STEP_SUMMARY` for user-friendly output

## Release Workflow

Trigger on tags (`v*`):

1. Create GitHub release with auto-generated notes
2. Update major version tag (e.g., `v1`)
