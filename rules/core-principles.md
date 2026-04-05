<!-- SPDX-License-Identifier: Apache-2.0 -->
<!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

# Core Principles

Reference for what belongs in the global `copilot-instructions.md`.
This is NOT path-scoped — it documents the always-loaded essentials.

## Identity

Anil Belur — LF/ODL infrastructure engineer (<askb23@gmail.com>).

## Non-Negotiable

- Pin GitHub Actions to SHA with version comment
- SPDX license headers on every file
- `pre-commit run --all-files` before every commit, never `--no-verify`
- `Signed-off-by:` on all commits (DCO)
- Never log secrets or credentials

## Working Style

- Concise and direct responses
- MVP approach — minimum viable first, then iterate
- Progress docs in `~/git/docs-mvp/` using `<repo-name>-DESCRIPTION.md`
- Master TODO: `~/git/docs-mvp/TODO-MASTER-TRACKER.md`

## Commit Format

`<type>: <subject>` with body and `Signed-off-by:` trailer.
Types: feat, fix, docs, test, refactor, chore, ci.

## Code Quality Baseline

- Bash: `set -euo pipefail`, shellcheck
- Python: type hints, black, flake8
- YAML: yamllint, prettier
- Actions: actionlint, SHA pinning
- Markdown: markdownlint

## Gerrit-First (ODL repos)

Use `git review` not `git push`. GitHub is a read-only mirror.
