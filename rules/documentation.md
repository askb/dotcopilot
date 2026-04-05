<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: "**/\*.md,docs/**"

# Documentation Standards

## README Structure

1. **Project Name** — brief description (1-2 sentences)
2. **Features** — bullet list
3. **Usage** — basic and advanced examples
4. **Inputs** — table with description, required, default
5. **Outputs** — table with description
6. **Examples** — real-world usage
7. **Troubleshooting** — common issues and solutions
8. **License** — SPDX identifier

## Progress Doc Naming

All docs in `~/git/docs-mvp/` using format:

```text
<repo-name>-PLAN.md
<repo-name>-STATUS.md
<repo-name>-IMPLEMENTATION.md
<repo-name>-FINAL_STATUS.md
```

Examples:

- `packer-build-action-IMPLEMENTATION.md`
- `releng-builder-WORKFLOW_FIX.md`

## Commit Messages

```text
<type>: <subject>

<body>

Signed-off-by: Anil Belur <askb23@gmail.com>
```

Types: feat, fix, docs, test, refactor, chore, ci

## CHANGELOG

Maintain a CHANGELOG.md following Keep a Changelog format.
Group changes: Added, Changed, Deprecated, Removed, Fixed, Security.
