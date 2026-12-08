---
id: QR-003
type: quality-requirement
title: Tenant isolation
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: []
tags: [quality-requirement]
dimensions: [secure]
priority: must
testable: false
---

# Tenant isolation

**Q42 dimensions.** Secure.

**Scenario (Q42 quality scenario).** > follows [[Q42]]

- **Source.** A request carrying another tenant's identifier in a request field.
- **Stimulus.** The request reads or writes tenant-owned rows.
- **Environment.** Any API or protocol adapter.
- **Response.** Tenant identity comes from authenticated server context; row security denies access to another tenant's rows.
- **Measure.** Proposed: 0 cross-tenant rows readable in the row-security test suite.

> [!assumption] The measure is proposed by the agent; the PRD (PRD invariant 8.) states the rule without a threshold.

**Applies to.** No FRs captured yet.
**Tensions.** None captured yet.
