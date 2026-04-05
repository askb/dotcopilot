#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
##############################################################################
# protect-files.sh — Warn or block edits to sensitive files
#
# Exit codes:
#   0 = allow the operation
#   2 = block the operation
##############################################################################

set -euo pipefail
IFS=$'\n\t'

# File path passed as argument
FILE_PATH="${1:-}"

if [[ -z "${FILE_PATH}" ]]; then
    echo "INFO: No file path provided, allowing operation."
    exit 0
fi

# Patterns that should be blocked (critical secrets)
BLOCK_PATTERNS=(
    '\.env$'
    '\.env\.'
    '\.pem$'
    '\.key$'
    '\.crt$'
    'credentials\.json$'
    'secrets/'
    '\.git/'
)

# Patterns that should warn (lock files — usually auto-generated)
WARN_PATTERNS=(
    'package-lock\.json$'
    'yarn\.lock$'
    'pnpm-lock\.yaml$'
)

for pattern in "${BLOCK_PATTERNS[@]}"; do
    if [[ "${FILE_PATH}" =~ ${pattern} ]]; then
        echo "ERROR: Blocked edit to sensitive file: ${FILE_PATH}" >&2
        echo "ERROR: This file matches protected pattern: ${pattern}" >&2
        exit 2
    fi
done

for pattern in "${WARN_PATTERNS[@]}"; do
    if [[ "${FILE_PATH}" =~ ${pattern} ]]; then
        echo "WARNING: Editing auto-generated file: ${FILE_PATH}" >&2
        echo "WARNING: This file is usually managed by package managers." >&2
        # Allow but warn — exit 0
        exit 0
    fi
done

exit 0
