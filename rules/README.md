<!-- SPDX-License-Identifier: Apache-2.0 -->
<!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

# Rules Directory

Rules serve two purposes:

1. **Reference documentation** for domain-specific coding standards
2. **Templates** for per-repo `.github/instructions/*.instructions.md` files

## How Copilot CLI Loads Instructions

Copilot CLI supports path-scoped instructions via `applyTo:` frontmatter:

```markdown
---
applyTo: "**/*.sh,scripts/**"
---

Your bash-specific instructions here...
```

These files go in a repo's `.github/instructions/` directory with the
`.instructions.md` extension. Only rules matching the current file context
are loaded — minimizing token cost.

## Usage

1. Browse the rules in this directory for the domain you need
2. Copy the relevant rule into your repo's `.github/instructions/` directory
3. Rename it with the `.instructions.md` extension
4. Adjust the `applyTo:` pattern if needed for your repo structure

## Example

To add bash standards to your repo:

```bash
mkdir -p .github/instructions
cp ~/git/dotcopilot/rules/bash-standards.md \
   .github/instructions/bash.instructions.md
```

## Token Cost

Only rules matching the current file are loaded. A repo with 8 rules files
might only load 1-2 at a time depending on what file you're editing.
Compare this to a monolithic 1200-line global file that's always loaded.

## Available Rules

| File                  | Scope                  | Description                           |
| --------------------- | ---------------------- | ------------------------------------- |
| `core-principles.md`  | Global                 | Essential principles (reference only) |
| `bash-standards.md`   | `**/*.sh`              | Bash scripting standards              |
| `python-standards.md` | `**/*.py`              | Python coding standards               |
| `github-actions.md`   | `.github/workflows/**` | Actions development                   |
| `openstack-infra.md`  | `packer/**`            | OpenStack infrastructure              |
| `jjb-development.md`  | `jjb/**`               | Jenkins Job Builder                   |
| `gerrit-workflow.md`  | `.github/workflows/**` | Gerrit CI integration                 |
| `security.md`         | `scripts/**`           | Security practices                    |
| `documentation.md`    | `**/*.md`              | Documentation standards               |
