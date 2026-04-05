<!-- SPDX-License-Identifier: Apache-2.0 -->
<!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

# Hooks

Shell scripts that act as guardrails for Copilot CLI operations.

## How Hooks Work

Hooks are shell scripts that validate operations before they execute.
They have **zero token cost** — they run as processes, not as LLM context.

### Exit Codes

| Code | Meaning             |
| ---- | ------------------- |
| `0`  | Allow the operation |
| `2`  | Block the operation |

Any other exit code is treated as an error (operation is allowed with a warning).

## Available Hooks

### protect-files.sh

Warns or blocks edits to sensitive files:

- **Blocked**: `.env`, `.pem`, `.key`, `.crt`, `credentials.json`, `secrets/`, `.git/`
- **Warned**: `package-lock.json`, `yarn.lock`, `pnpm-lock.yaml`

### scan-secrets.sh

Detects potential secrets in content:

- AWS access keys (`AKIA...`)
- GitHub tokens (`ghp_`, `gho_`, `github_pat_`)
- OpenAI keys (`sk-`)
- Bearer tokens
- Private key blocks
- Long base64-encoded strings

### block-dangerous-commands.sh

Blocks destructive commands:

- `git push origin main/master` (use PR or `git review`)
- `git push --force` (use `--force-with-lease`)
- `rm -rf /` or `rm -rf ~`
- `DROP TABLE`, `TRUNCATE TABLE`

## Customization

1. Copy a hook to your local config
2. Modify the patterns as needed
3. Ensure it remains shellcheck-compliant
4. Test with: `bash hooks/hook-name.sh "test input"`

## Installation

The `install.sh` script does NOT install hooks automatically.
Copy hooks manually to your Copilot CLI hook directory if supported.
