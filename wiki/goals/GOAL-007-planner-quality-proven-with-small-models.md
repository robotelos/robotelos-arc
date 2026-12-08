---
id: GOAL-007
type: goal
title: Planner quality proven with small models
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-006-robotelos-quality-documents-2026-12-08]]", "[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: []
tags: [goal]
stereotype: objective
beneficiary: ["[[STK-003-agent-builder]]"]
short-title:
parent: ["[[GOAL-001-durable-recoverable-agents-that-people-talk-to]]"]
metric: "small-model benchmark protocol results"
baseline: "baseline per ADR 0028"
target: "no regression on any protected slice"
horizon: "before the goal_task and react strategies are compared"
---

# Planner quality proven with small models

## Objective

- **Purpose.** Planning changes are decided by measurement
- **Advantage.** Agent builders can run good agents on small, cheap models
- **Metric.** small-model benchmark protocol results (origin: ADR 0028).

**Parent.** [[GOAL-001-durable-recoverable-agents-that-people-talk-to]].

## Impact

- **Addressed stakeholders:** [[STK-003-agent-builder]].
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> No horizon in the sources.

> [!assumption]
> Horizon "before the goal_task and react strategies are compared" is proposed from [ADR 0037](https://github.com/robotelos/robotelos/blob/main/docs/adr/0037-release-versioning-and-publishing.md) (first release v0.1.0; the voice gateway is not part of it). Not confirmed by the owner.
