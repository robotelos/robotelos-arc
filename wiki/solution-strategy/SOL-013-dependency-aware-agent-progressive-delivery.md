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
drivers: ["[[GOAL-008-safe-and-reproducible-agent-changes]]","[[QR-023-effective-revision-reproducibility]]","[[QR-024-dependency-reconciliation-converges-after-faults]]","[[QR-025-credential-revocation-overrides-pinned-revisions]]","[[QR-026-rollout-evidence-is-current-and-sufficient]]","[[QR-027-dependency-updates-do-not-slow-execution-admission]]","[[QR-028-dependency-provenance-is-auditable-without-secret-values]]","[[CON-007-one-logical-agent-rollout-mechanism]]","[[CON-008-logical-agent-delivery-is-kubernetes-independent]]","[[CON-009-credential-values-stay-in-the-fleet-trust-zone]]","[[QR-029-scalable-dependency-updates]]","[[QR-030-confidential-deployment-metadata]]"]
decisions: ["[[DR-013-separate-control-plane-and-data-plane-databases-with-a-compi]]","[[DR-014-shared-runtime-pools-no-workload-per-agent]]","[[DR-018-agent-rollouts-and-promotions-as-desired-state-resources]]","[[DR-015-fleet-sync-by-watch-manifest-and-observation-and-a-synced-or]]"]
state: target
superseded-by:
---

# Dependency-aware agent progressive delivery

> follows [[arc42]] (section 4). Proposed target; source authority remains the robotelos ADRs pending [[ISS-001-align-agent-delivery-adrs-with-owner-direction]].

## Quality goals and design trade-offs

The must-priority Q42 scenarios are the primary quality goals for logical agent delivery. The goal names state stakeholder outcomes; the linked scenarios define the acceptance measures.

| Quality goal | Architectural response |
|---|---|
| [[QR-023-effective-revision-reproducibility]]: reproducible configurations | Immutable effective lock and local execution pin; preserve artifact promotion |
| [[QR-024-dependency-reconciliation-converges-after-faults]]: reliable propagation | Durable, idempotent dependency reconciliation and exact impact detection |
| [[QR-025-credential-revocation-overrides-pinned-revisions]]: safe credential revocation | Independent revocation, cache invalidation and bounded offline authorization |
| [[QR-026-rollout-evidence-is-current-and-sufficient]]: safe promotion | Evidence tied to the exact candidate, environment-owned approval and safe remediation |
| [[QR-028-dependency-provenance-is-auditable-without-secret-values]]: transparent decisions | Causal metadata, revision diffs, reasoned status and consistent operator interfaces |
| [[QR-030-confidential-deployment-metadata]]: confidential metadata | Authorized references only, fleet-local secret values and tenant-scoped discovery |

Supporting quality requirements: [[QR-027-dependency-updates-do-not-slow-execution-admission]] protects live service; [[QR-029-scalable-dependency-updates]] measures background update throughput. They have separate benchmark budgets. Existing [[QR-016-fleet-sync-survives-network-and-pod-faults]] and [[QR-019-a-rollout-needs-no-redeployment]] already cover fleet recovery and restart-free logical rollout; [[QR-003-tenant-isolation]] and [[QR-014-no-secrets-or-payloads-in-telemetry]] govern tenant isolation and telemetry. Portability and maintainability are enforced by [[CON-007-one-logical-agent-rollout-mechanism]] and [[CON-008-logical-agent-delivery-is-kubernetes-independent]], not duplicated as separate quality scenarios. Offline availability yields to bounded revocation policy; promotion speed yields to adequate evidence; audit detail yields to confidentiality.

## Strategy

- **One deployable unit.** Extend the compiled environment-independent artifact with an immutable effective dependency lock per environment. Preserve artifact promotion and exact candidate/stable identity; rollout generations track delivery progress, not content identity. [[FR-107-version-and-lock-agent-dependencies]], [[FR-110-roll-out-effective-agent-revisions]].
- **Dependency reconciliation.** Add a dependency manager responsibility within [[BB-010-resource-management]] and [[BB-011-release-compiler]]. Index declared selectors and resolved edges in PostgreSQL, traverse reverse dependencies, process transactional outbox hints and reconcile current state. No graph DB or new service. Generate candidates with provenance and configurable update policies. [[FR-108-identify-agents-affected-by-dependency-changes]], [[FR-109-generate-candidates-after-dependency-changes]].
- **One progression path.** Extend [[BB-012-rollouts-and-environments]] Dispatch/Settle/Progress with exact candidate pins, dependency readiness, durable analysis and safe remediation. Keep environment-owned approvals. The fleet agent distributes metadata and immutable configuration; [[BB-016-engine-role]] admits and resumes using local pins. [[FR-111-check-dependency-readiness-in-target-fleets]], [[FR-112-evaluate-candidates-and-remediate-regressions]].
- **Credential security.** Preserve fleet-local intake and encryption, independent emergency revocation, expiry and reference-aware retention. No independent credential selection or fallback per call. [[FR-113-revoke-credentials-without-a-rollout]], [[FR-114-retire-dependencies-with-reference-awareness]].
- **Reuse boundary.** Adapt Flagger change detection, continuous analysis and safe rollback; Flux dependency reconciliation, artifact identity and automation; Argo Rollouts analysis template/run separation. Use existing GitOps controllers only optionally for physical runtime pools or external artifact acquisition. Review focused Flux Go libraries for licensing/dependencies separately.

Implementation sequence: URL-change E2E, credential-change E2E, continuous analysis, update policy and retention/UX. See [implementation issue 450](https://github.com/robotelos/robotelos/issues/450). The existing [[SOL-007-immutable-releases-delivered-as-desired-state]] records prior architecture, not this new target.
