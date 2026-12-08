---
id: QR-004
type: quality-requirement
title: The model cannot grant authority
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: []
tags: [quality-requirement]
dimensions: [secure, safe]
priority: must
testable: false
---

# The model cannot grant authority

**Q42 dimensions.** Secure, Safe.

**Scenario (Q42 quality scenario).** > follows [[Q42]]

- **Source.** A model proposes a plan using a tool or capability the agent is not granted.
- **Stimulus.** The plan is admitted.
- **Environment.** Any agent release.
- **Response.** Trusted deterministic code rejects the step; availability of a tool never implies permission.
- **Measure.** Proposed: 100% of ungranted capability uses rejected at admission in tests.

> [!assumption] The measure is proposed by the agent; the PRD (PRD invariants 5 and 9.) states the rule without a threshold.

**Applies to.** No FRs captured yet.
**Tensions.** None captured yet.
