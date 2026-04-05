<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

name: gerrit-submit
description: Guide the Gerrit submission workflow — lint, commit, and submit for review.

---

# Gerrit Submit Skill

Walk through the complete Gerrit submission process for ODL repositories.

## Workflow

### 1. Pre-flight Checks

```bash
# Ensure we're on a topic branch, not main/master
branch=$(git branch --show-current)
if [[ "${branch}" == "main" || "${branch}" == "master" ]]; then
    echo "ERROR: Create a topic branch first: git checkout -b fix/description"
    exit 1
fi
```

### 2. Run Pre-commit

```bash
pre-commit run --all-files
```

If any hooks fail, fix the issues before proceeding. Never use `--no-verify`.

### 3. Stage and Commit

```bash
git add -A
git commit -s -m "type: concise description

Detailed explanation of what changed and why.

Signed-off-by: Anil Belur <askb23@gmail.com>"
```

Commit message types: feat, fix, docs, test, refactor, chore, ci.

### 4. Submit for Review

```bash
# Submit with topic for grouping related changes
git review -t topic-name

# Or submit without topic
git review
```

### 5. Post-submit

- Monitor Gerrit for CI results
- Address reviewer feedback with `git commit --amend -s` + `git review`
- Do NOT create new commits for review feedback — amend the original
