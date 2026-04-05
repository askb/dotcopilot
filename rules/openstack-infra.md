<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: "packer/**,openstack-hot/**,cloud-init/\*\*"

# OpenStack Infrastructure Standards

## Bastion Pattern

```text
GitHub Runner (tag:ci) → Tailscale VPN → Bastion Host (tag:bastion) → Target VM
```

- Runner: `tag:ci`
- Bastion: `tag:bastion`
- ACL: `tag:ci` → `tag:bastion:22`
- Set `ephemeral: false` on OAuth keys to survive disconnects

## Authentication

- Generate both `clouds.yaml` AND `cloud-env.json`
- Auto-detect base64 encoding for passwords
- Use OAuth ephemeral keys over static credentials

## Resource Management

- Name resources: `bastion-${GITHUB_RUN_ID}`
- Tag all resources: `github_run_id`, `github_actor`, `created_by`
- Default timeout: 1800 seconds
- Always `trap cleanup EXIT`

## Troubleshooting

```bash
openstack --os-cloud openstack server list
openstack --os-cloud openstack server show <id>
openstack --os-cloud openstack console log show <id>
tailscale status && tailscale ping <hostname>
ssh -o ProxyCommand="ssh -W %h:%p bastion-ip" target-ip
```

## Packer Templates

- Use HCL format (`.pkr.hcl`)
- Variables in `.pkrvars.hcl` files
- Validate: `packer validate template.pkr.hcl`
- Debug: `PACKER_LOG=1 packer build template.pkr.hcl`
