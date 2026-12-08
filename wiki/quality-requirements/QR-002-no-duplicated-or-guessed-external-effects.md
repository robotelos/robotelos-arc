---
id: QR-002
type: quality-requirement
title: No duplicated or guessed external effects
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: []
tags: [quality-requirement]
dimensions: [reliable, safe]
priority: must
testable: false
---

# No duplicated or guessed external effects

**Q42 dimensions.** Reliable, Safe.

**Scenario (Q42 quality scenario).** > follows [[Q42]]

- **Source.** A capability call whose outcome is ambiguous (timeout, crash after send).
- **Stimulus.** The engine recovers the run.
- **Environment.** Recovery after a failure.
- **Response.** The effect keeps its idempotency identity, is reconciled, and stays UNKNOWN until reconciled; it is never retried as a fresh create nor reported as a failure.
- **Measure.** Proposed: 0 duplicate effects and 0 UNKNOWN outcomes reported as success or failure in the fault-injection suite.

> [!note] The measure is a draft, proposed by the agent and kept as such by the core maintainer ([[raw/sources/SRC-001-robotelos-prd-2026-12-02]], closing round Q3); set `testable: true` once a test suite checks it. The PRD states the rule without a threshold.

**Applies to.** No FRs captured yet.
**Tensions.** None captured yet.
