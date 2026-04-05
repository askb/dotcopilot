<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: ".github/workflows/\*\*"

# Workflow Instructions

## Gerrit Pipeline

ODL workflows follow a 3-4 job pipeline pattern:

1. **prepare** — Clear previous Gerrit votes, allow replication (`sleep 10s`)
2. **build/verify** — CI work (maven-verify, tox-verify, pre-commit linting)
3. **(optional) publish** — Artifact publishing
4. **vote** — Report conclusion back to Gerrit (`if: always()`)

Uses `lfit/gerrit-review-action` for Gerrit integration.

## Naming Conventions

- `gerrit-verify.yaml` — Gerrit patchset verification
- `gerrit-maven-merge.yaml` — Post-merge CI jobs
- `gerrit-packer-*-*.yaml` — Packer image build workflows
- `openstack-cron-*.yaml` — Scheduled cleanup jobs

## Reusable Workflows

- `compose-repo-linting.yaml` — Pre-commit linting
- `compose-maven-verify.yaml` — Maven verify build
- `gerrit-compose-required-tox-verify.yaml` — Tox verify
- `gerrit-required-info-yaml-verify.yaml` — INFO.yaml validation

## Standards

- Pin all actions to SHA with version comment
- `set -euo pipefail` in all bash steps
- `workflow_dispatch` trigger for debugging
- Resource cleanup with `if: always()`
