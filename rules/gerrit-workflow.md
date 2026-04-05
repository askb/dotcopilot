<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: ".github/workflows/\*\*"

# Gerrit Workflow Standards

## ODL Gerrit Pipeline

GitHub Actions workflows for ODL repos follow a 3-4 job pipeline:

1. **prepare** — Clear previous Gerrit votes, allow replication (`sleep 10s`)
2. **build/verify** — The actual CI work (maven-verify, tox-verify, linting)
3. **(optional) publish** — Artifact publishing (Nexus, container registry)
4. **vote** — Report conclusion back to Gerrit (`if: always()`)

Uses `lfit/gerrit-review-action` for Gerrit integration.

## Reusable Workflows

| Workflow                                   | Purpose              |
| ------------------------------------------ | -------------------- |
| `compose-repo-linting.yaml`                | Pre-commit linting   |
| `compose-maven-verify.yaml`                | Maven verify build   |
| `gerrit-compose-required-tox-verify.yaml`  | Tox verify           |
| `gerrit-required-info-yaml-verify.yaml`    | INFO.yaml validation |
| `gerrit-compose-required-maven-merge.yaml` | Maven merge + deploy |

## Naming Conventions

- `gerrit-verify.yaml` — Gerrit patchset verification
- `gerrit-maven-merge.yaml` — Post-merge CI jobs
- `gerrit-packer-*-*.yaml` — Packer image build workflows
- `openstack-cron-*.yaml` — Scheduled cleanup jobs

## Submit Process

```bash
pre-commit run --all-files
git commit -s -m "type: description"
git review -t topic-name
```
