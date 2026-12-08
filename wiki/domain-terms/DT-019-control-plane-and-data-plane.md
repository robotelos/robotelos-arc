---
id: DT-019
type: domain-term
title: Control plane and data plane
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

# Control plane and data plane

**Definition.** Two programs (ADR 0011).

**In context.** The control plane holds definitions, versions, releases and rollouts; the data plane serves conversations and runs agents from compiled releases, with its own database (ADR 0013). As built: `runtime/controlplane/cmd/controlplane`, `runtime/dataplane/cmd/dataplane` (roles `gateway`, `engine`, `dispatch`); migration chains `db/control`, `db/data`, `db/migrations`.

**Distinguish from.** See the robotelos glossary, section 2 (https://github.com/robotelos/robotelos/blob/main/docs/architecture/README.md).
