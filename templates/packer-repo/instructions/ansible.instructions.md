<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: "provision/**/\*.yml,provision/**/\*.yaml"

# Ansible Provisioning Instructions

## Standards

- Use FQCN (Fully Qualified Collection Names) for all modules
- Lint with `ansible-lint`
- YAML files must pass yamllint
- SPDX headers on all playbooks and role files

## Playbook Structure

```yaml
---
- name: Provision CI image
  hosts: all
  become: true
  tasks:
    - name: Update package cache
      ansible.builtin.apt:
        update_cache: true
      when: ansible_os_family == "Debian"

    - name: Install required packages
      ansible.builtin.package:
        name: "{{ item }}"
        state: present
      loop: "{{ packages }}"
```

## Best Practices

- Use `ansible.builtin.package` for cross-platform installs
- Clean caches at end of provisioning (reduce image size)
- Use handlers for service restarts
- Tag tasks for selective execution
