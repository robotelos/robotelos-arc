---
id: QR-023
type: quality-requirement
title: "Effective revision reproducibility"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-009-dependency-aware-agent-delivery]]"]
related: []
tags: [quality-requirement]
dimensions: [reliable, operable]
priority: must
testable: true
---

# Effective revision reproducibility

**Q42 dimensions.** reliable, operable.

**Scenario (Q42 quality scenario).** > follows [[Q42]]

- **Source.** Tenant administrator.
- **Stimulus.** Compile, canary, resume and roll back a dependency-only revision.
- **Environment.** Multiple fleets, stable and candidate share one artifact.
- **Response.** Every admission selects exactly one lock; existing execution pins stay unchanged; rollback restores exact available dependencies.
- **Measure.** 0 mixed configurations, 0 altered in-flight pins, 0 different digests for identical canonical locks in deterministic tests.

**Applies to.** [[FR-107-version-and-lock-agent-dependencies]], [[FR-110-roll-out-effective-agent-revisions]].
**Tensions.** [[QR-005-executions-are-pinned-to-an-immutable-release]]

> [!note] Target acceptance measures, not measured results. [[ISS-002-confirm-effective-revision-and-quality-targets]] records outstanding thresholds.
