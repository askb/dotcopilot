<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: "packer/\*\*"

# Packer Instructions

## Templates

- Use HCL format (`.pkr.hcl`)
- Variables in `.pkrvars.hcl` files
- Provisioning scripts in `packer/provision/`

## Validation

```bash
packer validate packer/templates/template.pkr.hcl
PACKER_LOG=1 packer build packer/templates/template.pkr.hcl
```

## OpenStack Integration

- Generate both `clouds.yaml` and `cloud-env.json`
- Use bastion pattern for SSH access
- Name resources: `packer-${GITHUB_RUN_ID}`
- Tag all resources for tracking

## Provisioning Scripts

- Must be shellcheck-compliant
- Use `set -euo pipefail`
- Install packages atomically
- Clean up caches at end (apt clean, yum clean)
