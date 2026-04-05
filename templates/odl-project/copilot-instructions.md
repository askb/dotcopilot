<!-- SPDX-License-Identifier: Apache-2.0 -->
<!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

# Project Copilot Instructions

<!-- Replace PROJECT_NAME with your ODL project name -->

This is an OpenDaylight project repository. It uses Gerrit for code review
and GitHub Actions for CI (triggered via Gerrit replication).

## Project Context

- **Language**: Java (Maven build system)
- **CI**: GitHub Actions with Gerrit integration
- **Code Review**: Gerrit (`git review`, not pull requests)
- **License**: EPL-1.0

## Key Directories

- `jjb/` — Jenkins Job Builder configuration (legacy CI)
- `packer/` — VM image definitions for CI infrastructure
- `scripts/` — Helper scripts for CI and builds
- `.github/workflows/` — GitHub Actions workflows (Gerrit-triggered)

## Workflow

1. Create topic branch: `git checkout -b fix/description`
2. Make changes
3. Run `pre-commit run --all-files`
4. Commit with DCO: `git commit -s -m "type: description"`
5. Submit: `git review -t topic-name`
6. Address review feedback: `git commit --amend -s && git review`

## Build

```bash
# JJB validation
jenkins-jobs test -r jjb/ -o jjb-output

# Packer validation
packer validate packer/templates/template.pkr.hcl
```
