<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: "jjb/\*\*"

# JJB Development Standards

## Project Structure

- Project configs: `jjb/<project>/<project>.yaml`
- Shared job groups: `jjb/releng-templates-java.yaml`
- Global defaults: `jjb/defaults.yaml`
- Global JJB submodule: `global-jjb/` (symlinked from `jjb/global-jjb`)

## Rules

- **NEVER** delete jobs — use `disable-job: true` for deprecation
- Validate: `jenkins-jobs test -r jjb/ -o jjb-output <job-name>`

## Key Parameters

| Parameter       | Description               | Example                   |
| --------------- | ------------------------- | ------------------------- |
| `build-node`    | Jenkins agent label       | `ubuntu2204-docker-4c-4g` |
| `mvn-settings`  | Maven settings credential | `project-settings`        |
| `build-timeout` | Timeout in minutes        | `60`                      |
| `java-version`  | JDK version               | `openjdk21`               |
| `mvn-version`   | Maven version             | `mvn39`                   |
| `disable-job`   | Disable without deleting  | `true`                    |

## Common Job Groups

- `odl-maven-jobs` — standard Maven build/verify/merge
- `odl-maven-javadoc-jobs` — Javadoc publishing
- `integration-csit-*` — CSIT robot test suites
