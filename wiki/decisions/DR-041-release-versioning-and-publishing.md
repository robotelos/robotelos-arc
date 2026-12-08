---
id: DR-041
type: decision-record
title: "Release versioning and publishing"
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-002-robotelos-adrs-and-adr-index-2026-12-08]]"]
related: []
tags: [decision-record, adr-0037]
aliases: ["ADR 0037"]
kind: architecture
decided: 2026-12-03
decision-makers: []
consulted: []
informed: []
drivers: ["[[QR-005-executions-are-pinned-to-an-immutable-release]]"]
amends: []
superseded-by: []
---

# Release versioning and publishing

> follows [[MADR]]. Mirrors robotelos [ADR 0037](https://github.com/robotelos/robotelos/blob/main/docs/adr/0037-release-versioning-and-publishing.md); the ADR is the authority (`custom/conventions.md`).

## Context and Problem Statement

See [ADR 0037](https://github.com/robotelos/robotelos/blob/main/docs/adr/0037-release-versioning-and-publishing.md), section "Context".

## Considered Options

See [ADR 0037](https://github.com/robotelos/robotelos/blob/main/docs/adr/0037-release-versioning-and-publishing.md).

## Decision Outcome

Release versioning and publishing: version from the git tag, GoReleaser, GHCR images and OCI charts, snapshots, signing (all decisions agreed by the owner on 2026-12-03).

- **robotelos status:** Accepted
- **Implemented:** partly (R1 to R3 built; R4 to R8 not)

## More Information

Status line of the ADR: Accepted, 2026-12-03 (proposed 2026-12-02). The owner agreed on 2026-12-03 that decisions 11 and 13 to 23 stand as written; owner decisions 1 to 10 and decision 12 were agreed before. Implementation is partial: R1, R2 and R3 are done; R4 to R8 are not.
