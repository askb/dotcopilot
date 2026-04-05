<!-- SPDX-License-Identifier: Apache-2.0 -->
<!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

# Project Copilot Instructions

<!-- Replace ACTION_NAME with your action name -->

This is a GitHub Actions composite action repository.

## Project Context

- **Type**: Composite GitHub Action
- **License**: Apache-2.0
- **Author**: Anil Belur (<askb23@gmail.com>)

## Standards

- Pin ALL external actions to SHA with version comment
- Inputs: `kebab-case`, Outputs: `snake_case`, Env: `SCREAMING_SNAKE_CASE`
- `set -euo pipefail` in all bash steps
- Input validation at step start
- SPDX headers on every file

## Testing

Three test workflows required:

1. `test-validate.yaml` — syntax/validation, no external deps
2. `test-build.yaml` — full integration
3. `test-error-handling.yaml` — failure scenarios

## Release

- Tag with semver: `v1.0.0`
- Update major version tag: `v1`
- Generate release notes
