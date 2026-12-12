---
id: GOAL-008
type: goal
title: "Safe and reproducible agent changes"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-011-dependency-aware-agent-delivery]]"]
related: []
tags: [goal]
stereotype: objective
beneficiary: ["[[STK-004-tenant-administrator]]","[[STK-003-agent-builder]]","[[STK-005-operator]]"]
short-title: Safe agent changes
parent: ["[[GOAL-001-durable-recoverable-agents-that-people-talk-to]]"]
metric: "untracked effective agent configuration changes in rollout and rollback tests"
baseline: "not measured; binding-only update gap documented in ADR 0032"
target: "0 (proposed acceptance target)"
horizon: "first delivery of dependency-aware AgentRollout (proposed)"
---

# Safe and reproducible agent changes

## Objective

- **Purpose.** An operator can test, release and reverse changes to an agent and its dependencies as one known configuration.
- **Advantage.** Builders and administrators can change a shared endpoint or credential without silently changing production or existing work.
- **Metric.** No untracked effective configuration changes in the dependency-update and rollback acceptance suite.

**Parent.** [[GOAL-001-durable-recoverable-agents-that-people-talk-to]].

## Impact

- **Addressed stakeholders:** see beneficiary.
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> Baseline, numeric targets and horizon are proposed, see [[ISS-002-confirm-effective-revision-and-quality-targets]].
