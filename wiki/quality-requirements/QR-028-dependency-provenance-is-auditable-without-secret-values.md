---
id: QR-028
type: quality-requirement
title: "Dependency provenance is auditable without secret values"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-009-dependency-aware-agent-delivery]]"]
related: []
tags: [quality-requirement]
dimensions: [secure, operable]
priority: must
testable: true
---

# Dependency provenance is auditable without secret values

**Q42 dimensions.** secure, operable.

**Scenario (Q42 quality scenario).** > follows [[Q42]]

- **Source.** Auditor or malicious cross-tenant caller.
- **Stimulus.** Inspect release locks, events, snapshot or update proposals.
- **Environment.** Multi-tenant production and failure logging.
- **Response.** Show authorized causal metadata and version IDs only; deny unrelated tenants.
- **Measure.** 0 plaintext credential bytes in control DB, snapshots, logs or audit fixtures; 0 successful cross-tenant lookups; all generated candidates have a causal reference.

**Applies to.** [[FR-107-version-and-lock-agent-dependencies]], [[FR-108-identify-agents-affected-by-dependency-changes]], [[FR-113-revoke-credentials-without-a-rollout]], [[FR-115-inspect-and-control-dependency-updates]].
**Tensions.** [[QR-003-tenant-isolation]], [[QR-014-no-secrets-or-payloads-in-telemetry]]

> [!note] Target acceptance measures, not measured results. [[ISS-002-confirm-effective-revision-and-quality-targets]] records outstanding thresholds.
