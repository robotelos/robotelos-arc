---
id: DR-001
type: decision-record
title: "Runtime, Harness, execution hosts, and durability"
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-002-robotelos-adrs-and-adr-index-2026-12-08]]"]
related: []
tags: [decision-record, adr-0001]
aliases: ["ADR 0001"]
kind: architecture
decided: 2026-11-10
decision-makers: []
consulted: []
informed: []
drivers: []
amends: []
superseded-by: []
---

# Runtime, Harness, execution hosts, and durability

> follows [[MADR]]. Mirrors robotelos [ADR 0001](https://github.com/robotelos/robotelos/blob/main/docs/adr/0001-runtime-harness-host-and-durability.md); the ADR is the authority (`custom/conventions.md`).

## Context and Problem Statement

See [ADR 0001](https://github.com/robotelos/robotelos/blob/main/docs/adr/0001-runtime-harness-host-and-durability.md), section "Context".

## Considered Options

See [ADR 0001](https://github.com/robotelos/robotelos/blob/main/docs/adr/0001-runtime-harness-host-and-durability.md).

## Decision Outcome

Runtime, Harness, execution hosts; the durability part is superseded by 0002.

- **robotelos status:** Accepted
- **Implemented:** partly

## More Information

Status line of the ADR: Accepted direction. Partly superseded by [ADR 0002](https://github.com/robotelos/robotelos/blob/main/docs/adr/0002-engine-owned-progression-and-operation-ledger.md): the Harness no longer owns durable progression, and the durability records merge into one Operation ledger. The choice of a durable engine, left open here, was settled by ADR 0002: no external durable engine is adopted. Everything else here stands.
