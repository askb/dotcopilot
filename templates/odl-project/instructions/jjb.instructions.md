<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: "jjb/\*\*"

# JJB Instructions

## Structure

- Project configs: `jjb/<project>/<project>.yaml`
- Shared groups: `jjb/releng-templates-java.yaml`
- Defaults: `jjb/defaults.yaml`
- Global JJB: `global-jjb/` submodule (symlinked from `jjb/global-jjb`)

## Rules

- **Never** delete jobs — set `disable-job: true`
- Validate: `jenkins-jobs test -r jjb/ -o jjb-output <job-name>`

## Key Parameters

- `build-node`: Jenkins agent (e.g., `ubuntu2204-docker-4c-4g`)
- `mvn-settings`: Maven settings credential name
- `build-timeout`: Timeout in minutes
- `java-version`: JDK version (e.g., `openjdk21`)
- `mvn-version`: Maven version (e.g., `mvn39`)
- `disable-job`: Set `true` to disable without deleting

## Common Groups

- `odl-maven-jobs` — Maven build/verify/merge
- `odl-maven-javadoc-jobs` — Javadoc publishing
