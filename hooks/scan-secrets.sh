#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
##############################################################################
# scan-secrets.sh — Detect potential secrets in content
#
# Reads content from stdin or file argument and checks for common secret
# patterns. Exit codes:
#   0 = no secrets found
#   2 = potential secret detected
##############################################################################

set -euo pipefail
IFS=$'\n\t'

CONTENT="${1:-}"
FOUND=0

# If no argument, read from stdin
if [[ -z "${CONTENT}" ]]; then
    CONTENT=$(cat)
fi

# Define patterns to scan for
declare -A PATTERNS
PATTERNS=(
    ["AWS Access Key"]='AKIA[0-9A-Z]{16}'
    ["GitHub PAT (classic)"]='ghp_[A-Za-z0-9_]{36}'
    ["GitHub OAuth Token"]='gho_[A-Za-z0-9_]{36}'
    ["GitHub PAT (fine-grained)"]='github_pat_[A-Za-z0-9_]{22,}'
    ["OpenAI API Key"]='sk-[A-Za-z0-9]{20,}'
    ["Bearer Token"]='Bearer [A-Za-z0-9\-._~+/]+=*'
    ["Private Key Block"]='-----BEGIN (RSA |EC |DSA )?PRIVATE KEY-----'
    ["Base64 Encoded Block (long)"]='[A-Za-z0-9+/]{64,}={0,2}'
)

for name in "${!PATTERNS[@]}"; do
    pattern="${PATTERNS[${name}]}"
    if echo "${CONTENT}" | grep -qE "${pattern}"; then
        echo "ERROR: Potential secret detected — ${name}" >&2
        FOUND=1
    fi
done

if [[ "${FOUND}" -eq 1 ]]; then
    echo "ERROR: Content contains potential secrets. Review before proceeding." >&2
    exit 2
fi

exit 0
