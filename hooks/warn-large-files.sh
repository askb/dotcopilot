#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
##############################################################################
# warn-large-files.sh — Block writes to build artifacts and binaries
##############################################################################

set -euo pipefail

# Patterns for files that should not be edited
BLOCKED_PATTERNS=(
    '\.tar\.gz$'
    '\.tar\.bz2$'
    '\.zip$'
    '\.jar$'
    '\.war$'
    '\.ear$'
    '\.class$'
    '\.pyc$'
    '\.pyo$'
    '\.so$'
    '\.dylib$'
    '\.dll$'
    '\.exe$'
    '\.bin$'
    '\.o$'
    '\.a$'
    '\.whl$'
    '\.iso$'
    '\.img$'
    '\.qcow2$'
    '\.vmdk$'
    'node_modules/'
    '__pycache__/'
    '\.terraform/'
    'dist/'
    'build/output'
)

# Size threshold in bytes (500KB)
SIZE_THRESHOLD=512000

# Read file path from argument or stdin
FILE_PATH="${1:-}"

if [[ -z "$FILE_PATH" ]]; then
    exit 0
fi

# Check against blocked patterns
for pattern in "${BLOCKED_PATTERNS[@]}"; do
    if [[ "$FILE_PATH" =~ $pattern ]]; then
        echo "BLOCKED: '$FILE_PATH' matches binary/artifact pattern '$pattern'" >&2
        echo "These files should not be edited directly." >&2
        exit 2
    fi
done

# Check file size if it exists
if [[ -f "$FILE_PATH" ]]; then
    FILE_SIZE=$(stat -c%s "$FILE_PATH" 2>/dev/null || stat -f%z "$FILE_PATH" 2>/dev/null || echo 0)
    if [[ "$FILE_SIZE" -gt "$SIZE_THRESHOLD" ]]; then
        SIZE_KB=$((FILE_SIZE / 1024))
        echo "WARNING: '$FILE_PATH' is ${SIZE_KB}KB (threshold: $((SIZE_THRESHOLD / 1024))KB)" >&2
        echo "Large files may indicate build artifacts or generated content." >&2
        exit 2
    fi
fi

exit 0
