---
id: SOL-013
type: solution-strategy
title: "Dependency-aware agent progressive delivery"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-009-dependency-aware-agent-delivery]]"]
related: []
tags: [solution-strategy]
drivers: ["[[GOAL-008-safe-and-reproducible-agent-changes]]","[[QR-023-effective-revision-reproducibility]]","[[QR-024-dependency-reconciliation-converges-after-faults]]","[[QR-025-credential-revocation-overrides-pinned-revisions]]","[[QR-026-rollout-evidence-is-current-and-sufficient]]","[[QR-027-dependency-updates-do-not-slow-execution-admission]]","[[QR-028-dependency-provenance-is-auditable-without-secret-values]]","[[CON-007-one-logical-agent-rollout-mechanism]]","[[CON-008-logical-agent-delivery-is-kubernetes-independent]]","[[CON-009-credential-values-stay-in-the-fleet-trust-zone]]"]
decisions: ["[[DR-013-separate-control-plane-and-data-plane-databases-with-a-compi]]","[[DR-014-shared-runtime-pools-no-workload-per-agent]]","[[DR-018-agent-rollouts-and-promotions-as-desired-state-resources]]","[[DR-015-fleet-sync-by-watch-manifest-and-observation-and-a-synced-or]]"]
state: target
superseded-by:
---

# Dependency-aware agent progressive delivery

> follows [[arc42]] (section 4). Proposed target; source authority remains the robotelos ADRs pending [[ISS-001-align-agent-delivery-adrs-with-owner-direction]].

## Strategy

- **One deployable unit.** Extend the compiled environment-independent artifact with an immutable effective dependency lock per environment. Preserve artifact promotion and exact candidate/stable identity; rollout generations track delivery progress, not content identity. [[FR-107-version-and-lock-agent-dependencies]], [[FR-110-roll-out-effective-agent-revisions]].
- **Dependency reconciliation.** Add a dependency manager responsibility within [[BB-010-resource-management]] and [[BB-011-release-compiler]]. Index declared selectors and resolved edges in PostgreSQL, traverse reverse dependencies, process transactional outbox hints and reconcile current state. No graph DB or new service. Generate candidates with provenance and configurable update policies. [[FR-108-identify-agents-affected-by-dependency-changes]], [[FR-109-generate-candidates-after-dependency-changes]].
- **One progression path.** Extend [[BB-012-rollouts-and-environments]] Dispatch/Settle/Progress with exact candidate pins, dependency readiness, durable analysis and safe remediation. Keep environment-owned approvals. The fleet agent distributes metadata and immutable configuration; [[BB-016-engine-role]] admits and resumes using local pins. [[FR-111-check-dependency-readiness-in-target-fleets]], [[FR-112-evaluate-candidates-and-remediate-regressions]].
- **Credential security.** Preserve fleet-local intake and encryption, independent emergency revocation, expiry and reference-aware retention. No independent credential selection or fallback per call. [[FR-113-revoke-credentials-without-a-rollout]], [[FR-114-retire-dependencies-with-reference-awareness]].
- **Reuse boundary.** Adapt Flagger change detection, continuous analysis and safe rollback; Flux dependency reconciliation, artifact identity and automation; Argo Rollouts analysis template/run separation. Use existing GitOps controllers only optionally for physical runtime pools or external artifact acquisition. Review focused Flux Go libraries for licensing/dependencies separately.

Implementation sequence: URL-change E2E, credential-change E2E, continuous analysis, update policy and retention/UX. See [implementation issue 450](https://github.com/robotelos/robotelos/issues/450). The existing [[SOL-007-immutable-releases-delivered-as-desired-state]] records prior architecture, not this new target.
