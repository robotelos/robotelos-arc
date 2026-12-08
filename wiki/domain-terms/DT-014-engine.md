---
id: DT-014
type: domain-term
title: Engine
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

# Engine

**Definition.** The platform component that owns progression: it claims a run, records Operations, enforces fencing, authorization, approvals and waits (ADR 0002).

**In context.** Pictures of the owner drawn before 2026-11-25 call this box "Agent Harness"; that name is retired (ADR 0022). As built: Package `runtime/dataplane/engine`; role `engine` of the data plane program (`runtime/dataplane/roles.go`).

**Distinguish from.** See the robotelos glossary, section 2 (https://github.com/robotelos/robotelos/blob/main/docs/architecture/README.md).
