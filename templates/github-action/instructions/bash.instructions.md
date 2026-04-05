<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: "scripts/\*_/_.sh"

# Bash Script Instructions

## Required Header

```bash
#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
set -euo pipefail
IFS=$'\n\t'
```

## Standards

- Functions: `lowercase_with_underscores`
- Conditionals: `[[ ]]` not `[ ]`
- Quote all variables: `"${var}"`
- Must pass shellcheck with zero warnings
- `trap cleanup EXIT` for resource cleanup

## GitHub Actions Integration

- Use `$GITHUB_OUTPUT` for outputs
- Use `$GITHUB_STEP_SUMMARY` for reports
- Mask secrets: `echo "::add-mask::${SECRET}"`
- Group log output: `echo "::group::Section"` / `echo "::endgroup::"`
