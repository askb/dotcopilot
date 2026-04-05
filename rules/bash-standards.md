<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: "**/\*.sh,**/scripts/\*\*"

# Bash Scripting Standards

## Required Header

```bash
#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
set -euo pipefail
IFS=$'\n\t'
```

## Patterns

- Functions: `lowercase_with_underscores`
- Conditionals: `[[ ]]` over `[ ]`
- Quote all variable expansions: `"${var}"`
- Validate all inputs at script start
- Must pass shellcheck with zero warnings

## Error Handling

```bash
function cleanup() {
    local exit_code=$?
    # cleanup logic
    exit "$exit_code"
}
trap cleanup EXIT
```

## Logging

```bash
log_info()  { echo "INFO: $*"; }
log_error() { echo "ERROR: $*" >&2; }
log_debug() { [[ "${DEBUG:-}" == "true" ]] && echo "DEBUG: $*"; }
```

## Security

- Never log secrets or credentials
- Use `echo "::add-mask::${SECRET}"` in GitHub Actions
- Auto-detect base64: `if echo "$VAR" | base64 -d &>/dev/null; then ...`
- Clean up temporary files in trap handler
