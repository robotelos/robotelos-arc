---
id: QR-025
type: quality-requirement
title: "Credential revocation overrides pinned revisions"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-009-dependency-aware-agent-delivery]]"]
related: []
tags: [quality-requirement]
dimensions: [secure, safe, reliable]
priority: must
testable: true
---

# Credential revocation overrides pinned revisions

**Q42 dimensions.** secure, safe, reliable.

**Scenario (Q42 quality scenario).** > follows [[Q42]]

- **Source.** Authorized administrator.
- **Stimulus.** Revoke a version during rollout or a durable run.
- **Environment.** Connected fleet or disconnected fleet within its configured expiry.
- **Response.** Deny future resolves once applied, invalidate caches and reject unsafe rollback; offline policy fails closed at expiry.
- **Measure.** 0 successful new resolutions after local revocation commit; 0 revoked targets admitted by rollback; measure propagation and expiry separately.

**Applies to.** [[FR-110-roll-out-effective-agent-revisions]], [[FR-113-revoke-credentials-without-a-rollout]].
**Tensions.** [[QR-014-no-secrets-or-payloads-in-telemetry]]

> [!note] Target acceptance measures, not measured results. [[ISS-002-confirm-effective-revision-and-quality-targets]] records outstanding thresholds.
