<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: "**/\*.sh,scripts/**"

# Bash Instructions

## Required Header

<!-- REUSE-IgnoreStart -->

```bash
#!/usr/bin/env bash
# SPDX-License-Identifier: EPL-1.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
set -euo pipefail
IFS=$'\n\t'
```

<!-- REUSE-IgnoreEnd -->

## Standards

- Functions: `lowercase_with_underscores`
- Conditionals: `[[ ]]` not `[ ]`
- Quote all variables: `"${var}"`
- Must pass shellcheck with zero warnings
- Always `trap cleanup EXIT` for resource cleanup
- Validate inputs at script start

## Logging

```bash
log_info()  { echo "INFO: $*"; }
log_error() { echo "ERROR: $*" >&2; }
```

## Security

- Never log secrets
- Use `echo "::add-mask::${SECRET}"` in Actions context
