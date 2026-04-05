<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: ".github/workflows/\*\*,action.yaml,action.yml"

# GitHub Actions Standards

## Naming

- **Inputs**: `kebab-case` (e.g., `packer-template`)
- **Outputs**: `snake_case` (e.g., `bastion_ip`)
- **Env vars**: `SCREAMING_SNAKE_CASE`
- **Secrets**: `SCREAMING_SNAKE_CASE_B64` for base64-encoded

## SHA Pinning (Required)

```yaml
# Pin ALL external actions to SHA with version comment
- uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
```

## Bash Steps

- Always `set -euo pipefail` in bash steps
- Use `$GITHUB_OUTPUT` for step outputs
- Use `$GITHUB_STEP_SUMMARY` for user-friendly reports
- Add `workflow_dispatch` trigger for manual debugging

## Resource Management

- Cleanup with `if: always()` on cleanup steps
- Name resources with `${{ github.run_id }}` for uniqueness
- Set `timeout-minutes` on all jobs

## Testing

Every action needs three test workflows:

1. `test-validate.yaml` — syntax/validation, no external deps
2. `test-build.yaml` — full integration with real resources
3. `test-error-handling.yaml` — failure scenarios, cleanup verification

## SPDX Header

```yaml
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
```
