---
id: DT-017
type: domain-term
title: Execution Provider
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-004-robotelos-glossary-docs-architecture-readme-md-2026-12-08]]"]
related: []
tags: [domain-term]
aliases: []
translations: {}
bounded-context: What runs an agent
agreed: false
stereotype:
---

# Execution Provider

**Definition.** The seam through which the engine runs a capability or tool call and later looks up its outcome.

**In context.**  As built: Interface `engine.Provider` with `Invoke` and `Lookup` (`runtime/dataplane/engine/types.go`). ADR 0022 fixes this as one of two abstractions; no third is added.

**Distinguish from.** See the robotelos glossary, section 2 (https://github.com/robotelos/robotelos/blob/main/docs/architecture/README.md).
