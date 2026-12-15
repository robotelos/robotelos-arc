---
id: GOAL-017
type: goal
title: "Continuous evidence-based agent improvement"
status: draft
created: 2026-12-15
updated: 2026-12-15
sources: ["[[raw/sources/SRC-011-purposeful-autonomy-platform-vision]]"]
related: ["[[FR-011-keep-the-platform-verifiably-correct]]","[[GOAL-007-planner-quality-proven-with-small-models]]","[[SOL-011-architecture-rules-enforced-by-tests-and-gates]]"]
tags: [goal]
stereotype: objective
beneficiary: ["[[STK-003-agent-builder]]","[[STK-004-tenant-administrator]]","[[STK-005-operator]]"]
short-title:
parent: ["[[GOAL-001-durable-recoverable-agents-that-people-talk-to]]"]
metric: "Fraction of agent changes evaluated against the required versioned scenario suite before promotion."
baseline:
target:
horizon:
---

# Continuous evidence-based agent improvement

## Objective

- **Purpose.** Teams evaluate agent behavior consistently and detect regressions before release, including changes to models, instructions, skills, capabilities and orchestration strategies.
- **Advantage.** Organizations improve agents using reproducible evidence rather than relying on demonstrations or marketing claims.
- **Metric.** Fraction of agent changes evaluated against the required versioned scenario suite before promotion.

**Parent.** [[GOAL-001-durable-recoverable-agents-that-people-talk-to]].

## Impact

- **Addressed stakeholders:** [[STK-003-agent-builder]], [[STK-004-tenant-administrator]], [[STK-005-operator]].
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> Define the protected suite, evidence requirements and release-gate policy; target and horizon remain open. Keep the existing planner benchmark objective as a distinct protected quality measure.
