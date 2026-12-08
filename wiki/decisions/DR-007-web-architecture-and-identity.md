---
id: DR-007
type: decision-record
title: "Web architecture and identity"
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-002-robotelos-adrs-and-adr-index-2026-12-08]]"]
related: []
tags: [decision-record, adr-0007]
aliases: ["ADR 0007"]
kind: architecture
decided: 2026-11-13
decision-makers: []
consulted: []
informed: []
drivers: []
amends: []
superseded-by: []
---

# Web architecture and identity

> follows [[MADR]]. Mirrors robotelos [ADR 0007](https://github.com/robotelos/robotelos/blob/main/docs/adr/0007-web-architecture-and-identity.md); the ADR is the authority (`custom/conventions.md`).

## Context and Problem Statement

See [ADR 0007](https://github.com/robotelos/robotelos/blob/main/docs/adr/0007-web-architecture-and-identity.md), section "Context".

## Considered Options

See [ADR 0007](https://github.com/robotelos/robotelos/blob/main/docs/adr/0007-web-architecture-and-identity.md).

## Decision Outcome

Web architecture and identity; the web hosting part is superseded by 0012.

- **robotelos status:** Proposed
- **Implemented:** partly

## More Information

Status line of the ADR: Proposed, 2026-11-13. The shape (Go control API, embedded React app, identity through standard OIDC) follows the project owner's direction; the choice of a default identity provider (decision 4) and the open questions at the end are not settled.
