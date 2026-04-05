#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
##############################################################################
# block-dangerous-commands.sh — Block destructive commands
#
# Checks a command string for dangerous patterns. Exit codes:
#   0 = command is safe
#   2 = command is blocked
##############################################################################

set -euo pipefail
IFS=$'\n\t'

COMMAND="${1:-}"

if [[ -z "${COMMAND}" ]]; then
    echo "INFO: No command provided, allowing operation."
    exit 0
fi

# Dangerous patterns and their explanations
declare -A DANGEROUS_COMMANDS
DANGEROUS_COMMANDS=(
    ["git push origin main"]="Use a pull request or git review instead of pushing directly to main."
    ["git push origin master"]="Use a pull request or git review instead of pushing directly to master."
    ["git push --force "]="Use --force-with-lease instead of --force for safer force pushes."
    ["git push -f "]="Use --force-with-lease instead of -f for safer force pushes."
    ["rm -rf /"]="Refusing to delete root filesystem."
    ["rm -rf ~/"]="Refusing to delete home directory."
    ["rm -rf ~"]="Refusing to delete home directory."
    ["DROP TABLE"]="Refusing to execute DROP TABLE — verify this is intentional."
    ["TRUNCATE TABLE"]="Refusing to execute TRUNCATE TABLE — verify this is intentional."
)

for pattern in "${!DANGEROUS_COMMANDS[@]}"; do
    if [[ "${COMMAND}" == *"${pattern}"* ]]; then
        reason="${DANGEROUS_COMMANDS[${pattern}]}"
        echo "ERROR: Blocked dangerous command." >&2
        echo "ERROR: Pattern: ${pattern}" >&2
        echo "ERROR: Reason: ${reason}" >&2
        exit 2
    fi
done

exit 0
