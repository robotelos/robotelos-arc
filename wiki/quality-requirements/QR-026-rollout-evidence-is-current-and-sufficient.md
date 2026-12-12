---
id: QR-026
type: quality-requirement
title: "Rollout evidence is current and sufficient"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-009-dependency-aware-agent-delivery]]"]
related: []
tags: [quality-requirement]
dimensions: [safe, reliable, operable]
priority: must
testable: true
---

# Rollout evidence is current and sufficient

**Q42 dimensions.** safe, reliable, operable.

**Scenario (Q42 quality scenario).** > follows [[Q42]]

- **Source.** Evaluation provider.
- **Stimulus.** Stale result, absent samples, provider outage or candidate regression.
- **Environment.** Canary in a gated environment.
- **Response.** Only matching sufficient evidence advances the candidate; unsafe rollback is refused.
- **Measure.** 0 promotions from stale or insufficient evidence in deterministic tests; 0 rollback admissions to revoked dependencies.

**Applies to.** [[FR-111-check-dependency-readiness-in-target-fleets]], [[FR-112-evaluate-candidates-and-remediate-regressions]].
**Tensions.** None identified.

> [!note] Target acceptance measures, not measured results. [[ISS-002-confirm-effective-revision-and-quality-targets]] records outstanding thresholds.
