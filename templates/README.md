<!-- SPDX-License-Identifier: Apache-2.0 -->
<!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

# Templates

Pre-built Copilot configuration templates for different project types.

## Usage

1. Identify your project type
2. Copy the template directory contents into your repo
3. Customize the instructions for your specific project

### Quick Install

```bash
# For an ODL project (builder, netconf, etc.)
TEMPLATE="odl-project"

# For a GitHub Action repo
TEMPLATE="github-action"

# For a Packer image repo
TEMPLATE="packer-repo"

# For a Python CLI tool
TEMPLATE="python-tool"

# Copy template files
cp ~/git/dotcopilot/templates/${TEMPLATE}/copilot-instructions.md .github/
mkdir -p .github/instructions
cp ~/git/dotcopilot/templates/${TEMPLATE}/instructions/*.instructions.md .github/instructions/

# Copy AGENTS.md if it exists
[[ -f ~/git/dotcopilot/templates/${TEMPLATE}/AGENTS.md ]] && \
    cp ~/git/dotcopilot/templates/${TEMPLATE}/AGENTS.md .
```

## Available Templates

### odl-project

For OpenDaylight repos (builder, netconf, controller, etc.):

- `copilot-instructions.md` — repo-wide context
- `AGENTS.md` — agent definitions
- `instructions/jjb.instructions.md` — JJB standards
- `instructions/packer.instructions.md` — Packer standards
- `instructions/bash.instructions.md` — Bash standards
- `instructions/workflows.instructions.md` — Gerrit workflow pipeline

### github-action

For GitHub Action repos (lfreleng-actions, packer-build-action):

- `copilot-instructions.md` — action development context
- `AGENTS.md` — agent definitions
- `instructions/action.instructions.md` — action.yaml standards
- `instructions/bash.instructions.md` — script standards
- `instructions/workflows.instructions.md` — CI workflow standards

### packer-repo

For Packer image build repos:

- `copilot-instructions.md` — Packer/OpenStack context
- `instructions/packer.instructions.md` — HCL standards
- `instructions/ansible.instructions.md` — provisioning standards

### python-tool

For Python CLI tools (lftools, etc.):

- `copilot-instructions.md` — Python project context
- `instructions/python.instructions.md` — Python standards
