<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: "scripts/**,**/\*.sh"

# Security Standards

## Secrets

- **Never** log secrets or credentials
- Use `echo "::add-mask::${SECRET}"` in GitHub Actions
- Store secrets with `_B64` suffix when base64-encoded
- Auto-detect encoding:

```bash
if echo "$PASSWORD" | base64 -d &>/dev/null; then
    PASSWORD=$(echo "$PASSWORD" | base64 -d)
fi
```

## Authentication

- Prefer OAuth ephemeral keys over static credentials
- Set `ephemeral: false` for keys that must survive disconnects
- Expiry: `EXPIRY_SECONDS=3600` (1 hour default)

## OpenStack clouds.yaml

```yaml
clouds:
  mycloud:
    auth:
      auth_url: $OS_AUTH_URL
      application_credential_id: $OS_APPLICATION_CREDENTIAL_ID
      application_credential_secret: $OS_APPLICATION_CREDENTIAL_SECRET
    region_name: $OS_REGION_NAME
```

## Tailscale ACL

- Runner: `tag:ci` → Bastion: `tag:bastion:22`
- Use `hostname: github-runner-${{ github.run_id }}`

## General

- Validate all user inputs
- Set job timeouts to prevent runaway processes
- Minimal permissions (principle of least privilege)
- Quote all variable expansions in bash
- No `eval`, no `curl | bash`
