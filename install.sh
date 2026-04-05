#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
##############################################################################
# install.sh — Install dotcopilot configuration files
#
# Usage:
#   bash install.sh [--link|--copy] [--backup]
#
# Options:
#   --link    Symlink files (default) — edits in repo propagate automatically
#   --copy    Copy files — independent copies, won't track repo changes
#   --backup  Back up existing files before overwriting
##############################################################################

set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COPILOT_DIR="${HOME}/.copilot"
GITHUB_DIR="${HOME}/.github"

MODE="link"
BACKUP=false

# Parse arguments
for arg in "$@"; do
    case "${arg}" in
        --link) MODE="link" ;;
        --copy) MODE="copy" ;;
        --backup) BACKUP=true ;;
        --help|-h)
            echo "Usage: bash install.sh [--link|--copy] [--backup]"
            echo ""
            echo "Options:"
            echo "  --link    Symlink files (default)"
            echo "  --copy    Copy files"
            echo "  --backup  Back up existing files before overwriting"
            exit 0
            ;;
        *)
            echo "ERROR: Unknown argument: ${arg}" >&2
            echo "Usage: bash install.sh [--link|--copy] [--backup]" >&2
            exit 1
            ;;
    esac
done

log_info() { echo "INFO: $*"; }
log_error() { echo "ERROR: $*" >&2; }

backup_file() {
    local target="$1"
    if [[ -e "${target}" ]] && [[ "${BACKUP}" == "true" ]]; then
        local backup
        backup="${target}.bak.$(date +%Y%m%d%H%M%S)"
        log_info "Backing up ${target} → ${backup}"
        mv "${target}" "${backup}"
    fi
}

install_file() {
    local source="$1"
    local target="$2"

    # Create parent directory
    mkdir -p "$(dirname "${target}")"

    # Remove existing file/symlink
    if [[ -e "${target}" ]] || [[ -L "${target}" ]]; then
        backup_file "${target}"
        rm -f "${target}"
    fi

    if [[ "${MODE}" == "link" ]]; then
        ln -sf "${source}" "${target}"
        log_info "Linked ${target} → ${source}"
    else
        cp "${source}" "${target}"
        log_info "Copied ${source} → ${target}"
    fi
}

install_file_if_missing() {
    local source="$1"
    local target="$2"

    mkdir -p "$(dirname "${target}")"

    if [[ -e "${target}" ]]; then
        log_info "Skipping ${target} (already exists)"
        return 0
    fi

    cp "${source}" "${target}"
    log_info "Copied ${source} → ${target} (initial copy)"
}

# --- Main installation ---

log_info "Installing dotcopilot configuration (mode: ${MODE})"

# Create directories
mkdir -p "${COPILOT_DIR}/agents"
mkdir -p "${GITHUB_DIR}"

# Install main instruction files
install_file "${SCRIPT_DIR}/copilot-instructions.md" \
    "${COPILOT_DIR}/copilot-instructions.md"

install_file "${SCRIPT_DIR}/copilot-instructions-vscode.md" \
    "${GITHUB_DIR}/copilot-instructions.md"

# Install agent files
for agent_file in "${SCRIPT_DIR}"/agents/*.md; do
    if [[ -f "${agent_file}" ]]; then
        agent_name="$(basename "${agent_file}")"
        install_file "${agent_file}" "${COPILOT_DIR}/agents/${agent_name}"
    fi
done

# Install config files (copy only, never overwrite)
install_file_if_missing "${SCRIPT_DIR}/config.json.example" \
    "${COPILOT_DIR}/config.json"

install_file_if_missing "${SCRIPT_DIR}/mcp-config.json.example" \
    "${COPILOT_DIR}/mcp-config.json"

log_info "Installation complete!"
log_info ""
log_info "Installed files:"
log_info "  ${COPILOT_DIR}/copilot-instructions.md"
log_info "  ${GITHUB_DIR}/copilot-instructions.md"
log_info "  ${COPILOT_DIR}/agents/*.md"
log_info "  ${COPILOT_DIR}/config.json (if new)"
log_info "  ${COPILOT_DIR}/mcp-config.json (if new)"
log_info ""
log_info "Edit ${COPILOT_DIR}/config.json to set your trusted_folders."
log_info "Edit ${COPILOT_DIR}/mcp-config.json to configure MCP servers."
