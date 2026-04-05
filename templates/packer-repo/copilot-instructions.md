<!-- SPDX-License-Identifier: Apache-2.0 -->
<!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

# Project Copilot Instructions

<!-- Replace REPO_NAME with your Packer repo name -->

This is a Packer image build repository for OpenStack CI infrastructure.

## Project Context

- **Type**: Packer image builds (HCL format)
- **Cloud**: OpenStack (VexxHost)
- **Network**: Tailscale VPN with bastion pattern
- **License**: Apache-2.0

## Build Pattern

```text
GitHub Runner (tag:ci) → Tailscale VPN → Bastion (tag:bastion) → Target VM
```

## Key Directories

- `templates/` — Packer HCL templates
- `vars/` — Variable files per cloud/OS
- `provision/` — Ansible playbooks and shell provisioners

## Validation

```bash
packer validate templates/template.pkr.hcl
packer build -var-file=vars/cloud.pkrvars.hcl templates/template.pkr.hcl
```
