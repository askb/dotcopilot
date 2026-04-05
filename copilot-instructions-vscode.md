<!-- SPDX-License-Identifier: Apache-2.0 -->
<!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

# VS Code Copilot Instructions

Anil Belur — LF/ODL infrastructure engineer. GitHub Actions specialist.

## GitHub Actions Standards

### Naming Conventions

- **Inputs**: `kebab-case` (e.g., `packer-template`)
- **Outputs**: `snake_case` (e.g., `bastion_ip`)
- **Env vars**: `SCREAMING_SNAKE_CASE`

### SHA Pinning (Required)

```yaml
# Always pin to SHA with version comment
- uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
```

### Composite Action Structure

```yaml
name: "Action Name"
description: "Clear description"
inputs:
  input-name:
    description: "Description with examples"
    required: true
runs:
  using: "composite"
  steps:
    - name: Validate inputs
      shell: bash
      run: |
        set -euo pipefail
        # validation logic
    - name: Main logic
      id: main
      shell: bash
      run: |
        set -euo pipefail
        echo "result=value" >> "$GITHUB_OUTPUT"
```

### Bash in Workflows

- Always `set -euo pipefail` in bash steps
- Use `$GITHUB_OUTPUT` for outputs, `$GITHUB_STEP_SUMMARY` for reports
- Resource cleanup with `if: always()`
- Add `workflow_dispatch` trigger for debugging

### Testing Patterns

Every action needs three test workflows:

1. **test-validate.yaml** — syntax/validation, no external deps
2. **test-build.yaml** — full integration with real resources
3. **test-error-handling.yaml** — failure scenarios, cleanup verification

### SPDX Headers

```yaml
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
```

## Commit Format

`<type>: <subject>` with `Signed-off-by:` — types: feat, fix, docs, test, ci

## Code Quality

- actionlint for workflow validation
- yamllint for YAML files
- shellcheck for bash scripts
- pre-commit run --all-files before commit
