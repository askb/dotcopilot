#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
##############################################################################
# uninstall.sh — Remove dotcopilot installed files
#
# Usage:
#   bash uninstall.sh
#
# Removes symlinks and copied files installed by install.sh.
# Does NOT remove config.json or mcp-config.json (user-customized).
##############################################################################

set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COPILOT_DIR="${HOME}/.copilot"
GITHUB_DIR="${HOME}/.github"

log_info() { echo "INFO: $*"; }

remove_file() {
    local target="$1"
    if [[ -e "${target}" ]] || [[ -L "${target}" ]]; then
        rm -f "${target}"
        log_info "Removed ${target}"
    fi
}

# --- Main uninstall ---

log_info "Uninstalling dotcopilot configuration"

# Remove main instruction files
remove_file "${COPILOT_DIR}/copilot-instructions.md"
remove_file "${GITHUB_DIR}/copilot-instructions.md"

# Remove agent files
for agent_file in "${SCRIPT_DIR}"/agents/*.md; do
    if [[ -f "${agent_file}" ]]; then
        agent_name="$(basename "${agent_file}")"
        remove_file "${COPILOT_DIR}/agents/${agent_name}"
    fi
done

# Clean up empty agents directory
if [[ -d "${COPILOT_DIR}/agents" ]]; then
    rmdir "${COPILOT_DIR}/agents" 2>/dev/null || true
fi

log_info "Uninstall complete!"
log_info ""
log_info "Preserved (user-customized):"
log_info "  ${COPILOT_DIR}/config.json"
log_info "  ${COPILOT_DIR}/mcp-config.json"
log_info ""
log_info "To remove everything: rm -rf ${COPILOT_DIR}"
