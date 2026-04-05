<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

name: packer-debug
description: Debug Packer build failures — console logs, SSH, bastion status, OpenStack resources.

---

# Packer Debug Skill

Systematic debugging of Packer image build failures in OpenStack environments.

## Step 1: Check Build Status

```bash
# View recent workflow runs
gh run list --workflow=packer-build.yaml --limit=5

# Get failed run logs
gh run view <run-id> --log-failed
```

## Step 2: Check OpenStack Resources

```bash
# List servers — look for stuck build VMs
openstack --os-cloud openstack server list

# Check server console log for boot errors
openstack --os-cloud openstack server show <instance-id>
openstack --os-cloud openstack console log show <instance-id>
```

## Step 3: Check Bastion Connectivity

```bash
# Verify Tailscale is connected
tailscale status

# Ping bastion host
tailscale ping <bastion-hostname>

# Test SSH through bastion
ssh -o ProxyCommand="ssh -W %h:%p bastion-ip" target-ip
```

## Step 4: Check Packer Logs

```bash
# Enable verbose logging
PACKER_LOG=1 packer build template.pkr.hcl

# Validate template first
packer validate template.pkr.hcl
```

## Step 5: Common Failures

| Symptom        | Cause                     | Fix                                   |
| -------------- | ------------------------- | ------------------------------------- |
| SSH timeout    | Bastion down or ACL issue | Check `tailscale status`, verify tags |
| Auth error     | Expired credentials       | Regenerate OAuth ephemeral key        |
| Boot failure   | Bad cloud-init            | Check `console log show` output       |
| Quota exceeded | Too many resources        | Clean up stale VMs and volumes        |

## Step 6: Cleanup

```bash
# Delete stuck build VMs
openstack --os-cloud openstack server delete <instance-id>

# Delete orphaned volumes
openstack --os-cloud openstack volume list --status error
openstack --os-cloud openstack volume delete <volume-id>
```
