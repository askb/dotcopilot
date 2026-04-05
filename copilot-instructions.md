<!-- SPDX-License-Identifier: Apache-2.0 -->
<!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

# Global Copilot Instructions

## Identity

Anil Belur — Linux Foundation / OpenDaylight infrastructure engineer.
Primary domains: GitHub Actions, Packer image builds, JJB, OpenStack, Tailscale.
Contact: <askb23@gmail.com> | GitHub: askb

## Working Style

- **Concise & direct** — actionable responses, no filler
- **MVP approach** — minimum viable first, iterate
- **Iterative** — break large tasks into phases with tracking

## Progress Documentation

Complex tasks get tracking docs in `~/git/docs-mvp/`:

- `<repo-name>-PLAN.md` — architecture and phases
- `<repo-name>-STATUS.md` — current state and blockers
- `<repo-name>-IMPLEMENTATION.md` — detailed changes
- `<repo-name>-FINAL_STATUS.md` → moves to `~/git/docs-mvp/completed/`

**Master TODO**: `~/git/docs-mvp/TODO-MASTER-TRACKER.md` — review at session start,
add all new tasks immediately, update status on completion.

## Commit Standards

Format: `<type>: <subject>` — types: feat, fix, docs, test, refactor, chore, ci

```text
feat: add OAuth ephemeral key support

Implement ephemeral key generation for OpenStack auth.

Signed-off-by: Anil Belur <askb23@gmail.com>
```

Always `git commit -s` (DCO). Prefer `git pull --rebase`.

## Gerrit-First Development (ODL repos)

- Submit via `git review` — NOT `git push` or pull requests
- GitHub is a **read-only mirror** for ODL repos
- Group related changes with `git review -t <topic>`

## NON-NEGOTIABLE Rules

### Pin GitHub Actions to SHA

```yaml
# NEVER floating tags
- uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
```

### Pre-commit Required

- Run `pre-commit run --all-files` before every commit
- **NEVER** use `--no-verify` to bypass hooks
- If a hook fails, fix the issue — do not disable the hook

### SPDX License Headers on All Files

<!-- REUSE-IgnoreStart -->

```bash
# Apache-2.0 for LF infra repos
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>

# EPL-1.0 for ODL project repos
# SPDX-License-Identifier: EPL-1.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
```

<!-- REUSE-IgnoreEnd -->

## Code Quality

- **Bash**: `set -euo pipefail`, shellcheck with zero warnings
- **Python**: 3.8+ (prefer 3.11+), type hints, black (120), flake8, isort
- **YAML**: yamllint, prettier
- **Actions**: actionlint, SHA pinning, `workflow_dispatch` for debug
- **Markdown**: markdownlint

## Error Handling

**Bash**:

```bash
set -euo pipefail
IFS=$'\n\t'
trap cleanup EXIT
```

**Python**: type hints on all functions, Google-style docstrings.

## Security

- **Never** log secrets or credentials
- Use `echo "::add-mask::${SECRET}"` in GitHub Actions
- Auto-detect base64 encoding:

```bash
if echo "$PASSWORD" | base64 -d &>/dev/null; then
    PASSWORD=$(echo "$PASSWORD" | base64 -d)
fi
```

- Use OAuth ephemeral keys over static credentials
- Minimal permissions principle

## Key Repositories

| Repo                                 | Purpose                                |
| ------------------------------------ | -------------------------------------- |
| `releng/builder`                     | JJB configs, Packer images, CI scripts |
| `lfreleng-actions`                   | 40+ reusable GitHub Actions            |
| `packer-build-action`                | OpenStack image builds via Actions     |
| `tailscale-openstack-bastion-action` | Ephemeral bastion for secure builds    |
| `lftools`                            | CLI tools for LF infrastructure        |
| `global-jjb`                         | Shared Jenkins job templates           |

## GitHub Actions Naming

- **Inputs**: `kebab-case`
- **Outputs**: `snake_case`
- **Env vars**: `SCREAMING_SNAKE_CASE`
- **Secrets**: `SCREAMING_SNAKE_CASE_B64` for base64-encoded

## OpenStack / Packer Pattern

```text
GitHub Runner (tag:ci) → Tailscale VPN → Bastion (tag:bastion) → Target VM
```

- Generate both `clouds.yaml` AND `cloud-env.json`
- Name resources: `bastion-${GITHUB_RUN_ID}`
- Timeout-based cleanup, `trap cleanup EXIT`

## Domain-Specific Rules

Detailed rules for specific file types are in per-repo
`.github/instructions/*.instructions.md` files with `applyTo:` frontmatter.
See the `dotcopilot` repo `rules/` and `templates/` directories.
