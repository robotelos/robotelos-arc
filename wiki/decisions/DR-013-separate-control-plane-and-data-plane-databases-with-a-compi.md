---
id: DR-013
type: decision-record
title: "Separate control plane and data plane databases, with a compiled flat release"
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-002-robotelos-adrs-and-adr-index-2026-12-08]]"]
related: []
tags: [decision-record, adr-0013]
aliases: ["ADR 0013"]
kind: architecture
decided: 2026-11-25
decision-makers: []
consulted: []
informed: []
drivers: ["[[CON-006-go-control-plane-and-data-plane-on-postgresql]]", "[[QR-005-executions-are-pinned-to-an-immutable-release]]"]
amends: []
superseded-by: []
---

# Separate control plane and data plane databases, with a compiled flat release

> follows [[MADR]]. Mirrors robotelos [ADR 0013](https://github.com/robotelos/robotelos/blob/main/docs/adr/0013-separate-control-plane-and-data-plane-databases.md); the ADR is the authority (`custom/conventions.md`).

## Context and Problem Statement

See [ADR 0013](https://github.com/robotelos/robotelos/blob/main/docs/adr/0013-separate-control-plane-and-data-plane-databases.md), section "Context".

## Considered Options

See [ADR 0013](https://github.com/robotelos/robotelos/blob/main/docs/adr/0013-separate-control-plane-and-data-plane-databases.md).

## Decision Outcome

Separate control and data databases; compiled flat release; distribution by pull.

- **robotelos status:** Accepted
- **Implemented:** partly

## More Information

Status line of the ADR: Accepted, 2026-11-25 (owner decision O7 of the architecture consolidation). Proposed 2026-11-16 on the project owner's direction (split by workload; the data plane keeps a flat configuration of an agent). **Amended 2026-11-18:** distribution is by pull, by the fleet agent, not by push from a control plane role (decision 5); the decisions, consequences and alternatives below say so.
