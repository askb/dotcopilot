<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

name: setup-project
description: Scan current project to detect tech stack and suggest dotcopilot templates to copy.

---

# Setup Project Skill

Analyze the current project directory and recommend which Copilot configuration
templates to install from the dotcopilot repository.

## Steps

1. **Detect tech stack** by scanning for marker files:
   - `jjb/` directory → ODL project template
   - `action.yaml` or `action.yml` → GitHub Action template
   - `*.pkr.hcl` files → Packer repo template
   - `setup.py`, `setup.cfg`, `pyproject.toml` → Python tool template
   - `.github/workflows/` → needs workflow instructions

2. **Check existing configuration**:
   - `.github/copilot-instructions.md` exists?
   - `.github/instructions/` directory exists?
   - `AGENTS.md` or `CLAUDE.md` exists?

3. **Recommend templates** from `~/git/dotcopilot/templates/`:
   - `odl-project/` — for ODL repos with JJB, Packer, workflows
   - `github-action/` — for GitHub Action repos
   - `packer-repo/` — for standalone Packer repos
   - `python-tool/` — for Python CLI tools

4. **Generate install commands**:

```bash
# Example output for an ODL project
mkdir -p .github/instructions
cp ~/git/dotcopilot/templates/odl-project/copilot-instructions.md .github/
cp ~/git/dotcopilot/templates/odl-project/AGENTS.md .
cp ~/git/dotcopilot/templates/odl-project/instructions/*.instructions.md .github/instructions/
```
