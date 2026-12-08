---
id: DT-009
type: domain-term
title: Capability
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-004-robotelos-glossary-docs-architecture-readme-md-2026-12-08]]"]
related: []
tags: [domain-term]
aliases: []
translations: {}
bounded-context: What an agent is made of
agreed: false
stereotype:
---

# Capability

**Definition.** A semantic unit of work with a typed contract (inputs, outputs, effect class) that the Task Planner of `goal_task` selects and the engine runs through an Execution Provider.

**In context.** Capabilities belong to `goal_task` only; `react` never sees them. As built: Go literals in `runtime/dataplane/capabilities` (`registry.go` and the sub-packages). Target: a control-plane resource and a list of capability ids in the release (ADR 0019).

**Distinguish from.** See the robotelos glossary, section 2 (https://github.com/robotelos/robotelos/blob/main/docs/architecture/README.md).
