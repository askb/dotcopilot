<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: "**/\*.pkr.hcl,**/\*.pkrvars.hcl"

# Packer Instructions

## Template Format

- Use HCL format (`.pkr.hcl`) — not JSON
- Variables in `.pkrvars.hcl` files
- One template per OS/image type

## Required Elements

- `source` block with OpenStack builder
- `build` block with provisioners
- Variable declarations with descriptions and defaults
- SPDX header comment

## OpenStack Source

```hcl
source "openstack" "image-name" {
  flavor       = var.flavor
  image_name   = var.image_name
  source_image = var.source_image
  networks     = [var.network_id]
  ssh_username = var.ssh_username

  # Bastion proxy for Tailscale
  ssh_bastion_host     = var.ssh_bastion_host
  ssh_bastion_username = var.ssh_bastion_username
}
```

## Validation

```bash
packer validate template.pkr.hcl
packer fmt -check template.pkr.hcl
PACKER_LOG=1 packer build template.pkr.hcl
```
