<!-- SPDX-License-Identifier: Apache-2.0 -->
<!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

# Contributing to dotcopilot

Thank you for your interest in contributing to dotcopilot! This guide will
help you get started.

## Getting Started

### Fork and Clone

```bash
# Fork via GitHub UI, then clone your fork
git clone https://github.com/<your-username>/dotcopilot.git
cd dotcopilot
```

### Development Setup

```bash
# Install pre-commit hooks
pip install pre-commit
pre-commit install
pre-commit install --hook-type commit-msg

# Verify hooks work
pre-commit run --all-files
```

## Making Changes

### Branch Naming

Create a topic branch for your changes:

```bash
git checkout -b feat/add-new-agent
git checkout -b fix/hook-permissions
git checkout -b docs/update-readme
```

### Commit Message Format

This project uses [Conventional Commits](https://www.conventionalcommits.org/)
and requires [DCO sign-off](https://developercertificate.org/) on all commits.

```text
type: short description

Optional longer description explaining the change.

Signed-off-by: Your Name <your-email@example.com>
```

**Types**: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`, `ci`

Use `git commit -s` to automatically add the sign-off line.

### SPDX License Headers

**All new files must include SPDX headers.** This is enforced by the REUSE
compliance check in CI.

For YAML and shell scripts:

```yaml
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
```

For Markdown files:

```markdown
<!-- SPDX-License-Identifier: Apache-2.0 -->
<!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->
```

For files that do not support comments (JSON, etc.), add an entry to
`.reuse/dep5` instead.

### Pre-commit Hooks

Run hooks before every commit:

```bash
# Run on all files
pre-commit run --all-files

# Run a specific hook
pre-commit run shellcheck --all-files
```

**Never** use `--no-verify` to bypass hooks. If a hook fails, fix the
underlying issue.

### Shell Scripts

All shell scripts must:

- Use `#!/usr/bin/env bash` shebang
- Include `set -euo pipefail`
- Pass `shellcheck` with no warnings
- Have SPDX license headers

## Pull Request Process

1. Ensure all pre-commit hooks pass
2. Update `README.md` if you changed the directory structure
3. Verify SPDX headers are present on all new files
4. Submit a pull request with a clear description of changes
5. The PR template checklist must be fully completed
6. Wait for CI checks to pass and a maintainer review

## Code of Conduct

This project follows the
[Contributor Covenant Code of Conduct](https://www.contributor-covenant.org/version/2/1/code_of_conduct/).
Be respectful and constructive in all interactions.

## Questions?

Open an issue with the `question` label if anything is unclear.
