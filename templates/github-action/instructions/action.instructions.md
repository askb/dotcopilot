<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: "action.yaml,action.yml"

# Action Definition Instructions

## Structure

```yaml
name: "Action Name"
description: "Clear, concise description"
author: "Anil Belur <askb23@gmail.com>"

inputs:
  input-name:
    description: "Description with examples"
    required: true
    default: "sensible-default"

outputs:
  output_name:
    description: "Output description"
    value: ${{ steps.step-id.outputs.output_name }}

runs:
  using: "composite"
  steps:
    - name: Validate inputs
      shell: bash
      run: |
        set -euo pipefail
        # validation logic

    - name: Main logic
      id: step-id
      shell: bash
      run: |
        set -euo pipefail
        echo "output_name=value" >> "$GITHUB_OUTPUT"
```

## Naming

- Inputs: `kebab-case`
- Outputs: `snake_case`
- Steps: descriptive names

## Requirements

- SPDX header on action.yaml
- Input validation in first step
- `$GITHUB_STEP_SUMMARY` for user-facing output
