---
id: ISS-002
type: issue
title: "Confirm effective revision and quality targets"
status: open
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-009-dependency-aware-agent-delivery]]"]
related: []
tags: [issue]
severity: major
kind: question
category: architecture
raised-by:
owner:
resolved: null
---

# Confirm effective revision and quality targets

**What's unresolved.** Exact persistence/API terminology (definition vs compiled artifact vs effective revision), update policy defaults, eligible cohort scope (execution vs conversation), stage-specific approval/evidence and required-fleet readiness semantics, separate candidate fan-out and serving latency budgets, connected revocation propagation and offline authorization bounds, agent-specific evidence thresholds, retention limits, treatment of externally invalidated dependencies and destination-specific evaluation evidence need validation.

**Affects.** [[GOAL-008-safe-and-reproducible-agent-changes]], [[SOL-013-dependency-aware-agent-progressive-delivery]], [[FR-107-version-and-lock-agent-dependencies]], [[FR-108-identify-agents-affected-by-dependency-changes]], [[FR-109-generate-candidates-after-dependency-changes]], [[FR-110-roll-out-effective-agent-revisions]], [[FR-111-check-dependency-readiness-in-target-fleets]], [[FR-112-evaluate-candidates-and-remediate-regressions]], [[FR-113-revoke-credentials-without-a-rollout]], [[FR-114-retire-dependencies-with-reference-awareness]], [[FR-115-inspect-and-control-dependency-updates]], [[QR-027-dependency-updates-do-not-slow-execution-admission]], [[QR-029-scalable-dependency-updates]], [[QR-025-credential-revocation-overrides-pinned-revisions]], [[QR-026-rollout-evidence-is-current-and-sufficient]].

**Context / evidence.** [[raw/sources/SRC-009-dependency-aware-agent-delivery]]; [implementation issue 450](https://github.com/robotelos/robotelos/issues/450). The [implementation plan](https://github.com/robotelos/robotelos/blob/f3521454999142e4cbd6e1756f41071360a46bdc/docs/architecture/dependency-aware-agent-delivery-plan.md) documents existing generation-based binding pins, artifact-only observations and the migration constraints. The prior retention rule may conflict with durable execution pins.

**Options.** [Proposed ADR 0046](https://github.com/robotelos/robotelos/blob/f3521454999142e4cbd6e1756f41071360a46bdc/docs/adr/0046-effective-revisions-for-agent-delivery.md) recommends a dedicated effective revision, preserving the existing conversation-based cohort and persisted conversation selection. Prepare eligible candidates automatically. Require the exact destination configuration to pass its specific gate. Retain versions while authorized references remain live, subject to revocation and erasure. Benchmark fan-out and local admission separately before setting thresholds. Use 1,000 affected agent/environment pairs as an initial proposed fixture and evaluate the proposed <5% additional p95 admission and first-audio latency against existing baselines. Confirm a convergence time/resource budget and explicit revocation bounds. No target is an approved SLO yet. Require destination-specific readiness and evidence; distinguish pre-canary authorization from final promotion, and document which evidence may be reused across environments. Must-priority evidence enforcement and deletion guards are recommended for the first applicable slices; richer continuous automation and housekeeping may follow. Confirm these priority refinements and the permitted scope of explicit recovery of blocked running executions.

**Resolution.** Open, to be reviewed during implementation design. Proposed quality measures are not observed performance or approved SLOs.
