---
id: CON-006
type: constraint
title: Go control plane and data plane on PostgreSQL
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: []
tags: [constraint]
category: technical
---

# Go control plane and data plane on PostgreSQL

**Constraint.** Robotelos runs as a Go control plane and a Go data plane, persisted directly in PostgreSQL with SQL migrations.

**Rationale / origin.** PRD sections 1 and 4.

**Impact.** Rules out other primary stores. Whether the two planes share one database is open, see the open points.
