<!-- SPDX-License-Identifier: Apache-2.0 -->
<!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

# Project Copilot Instructions

<!-- Replace TOOL_NAME with your Python tool name -->

This is a Python CLI tool for Linux Foundation infrastructure automation.

## Project Context

- **Language**: Python 3.8+ (prefer 3.11+)
- **Framework**: Click for CLI
- **License**: Apache-2.0 (LF infra) or EPL-1.0 (ODL)

## Standards

- Type hints on all function signatures
- Google-style docstrings
- Black formatter (line-length 120)
- isort for imports
- flake8 + mypy for linting
- pytest for testing

## Build & Test

```bash
# Install in development mode
pip install -e ".[dev]"

# Run tests
pytest

# Lint
tox -e lint

# Format
black --check .
isort --check .
```
