---
id: DR-009
type: decision-record
title: "Genkit Go provides model access, tool calling, MCP and skills, under the engine"
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-002-robotelos-adrs-and-adr-index-2026-12-08]]"]
related: []
tags: [decision-record, adr-0009]
aliases: ["ADR 0009"]
kind: architecture
decided: 2026-11-16
decision-makers: []
consulted: []
informed: []
drivers: []
amends: []
superseded-by: []
---

# Genkit Go provides model access, tool calling, MCP and skills, under the engine

> follows [[MADR]]. Mirrors robotelos [ADR 0009](https://github.com/robotelos/robotelos/blob/main/docs/adr/0009-genkit-for-model-access-tools-and-skills.md); the ADR is the authority (`custom/conventions.md`).

## Context and Problem Statement

See [ADR 0009](https://github.com/robotelos/robotelos/blob/main/docs/adr/0009-genkit-for-model-access-tools-and-skills.md), section "Context".

## Considered Options

See [ADR 0009](https://github.com/robotelos/robotelos/blob/main/docs/adr/0009-genkit-for-model-access-tools-and-skills.md).

## Decision Outcome

Genkit Go for model access; tools, MCP and skills through it are not built (see 0020, 0024).

- **robotelos status:** Accepted for model access
- **Implemented:** partly

## More Information

Status line of the ADR: Accepted for model access, 2026-11-16 (adapter built in `runtime/dataplane/models`, Ollama first). The project owner decided not to re-implement model access, multiple providers, tool calling or skills, and asked for a spike; the spike passed (below). Tools, MCP and skills are still not built.
