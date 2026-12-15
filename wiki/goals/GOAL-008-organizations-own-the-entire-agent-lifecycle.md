---
id: GOAL-008
type: goal
title: "Productive development and operation across the agent lifecycle"
status: draft
created: 2026-12-15
updated: 2026-12-15
sources: ["[[raw/sources/SRC-011-purposeful-autonomy-platform-vision]]","[[raw/sources/SRC-012-goal-readability-and-architecture-review]]"]
related: ["[[FR-001-manage-agents-and-releases-declaratively]]","[[FR-013-roll-out-promote-pause-and-roll-back-a-release-by-cohort]]"]
tags: [goal]
stereotype: objective
beneficiary: ["[[STK-003-agent-builder]]","[[STK-004-tenant-administrator]]","[[STK-005-operator]]"]
short-title:
parent: ["[[GOAL-001-durable-recoverable-agents-that-people-talk-to]]"]
metric: "Elapsed time from starting a representative agent change to verified deployment of its evaluated release"
baseline:
target:
horizon:
---

# Productive development and operation across the agent lifecycle

## Objective

- **Purpose.** Teams can develop and test an agent, publish a version, deploy it safely, inspect its behavior and update or roll it back through a consistent platform.
- **Advantage.** Developers, administrators and operators spend less time building release tooling and can deliver changes with confidence.
- **Metric.** Elapsed time from starting a representative agent change to verified deployment of its evaluated release.

**Example.** A team adds a billing capability, tests it against a reference suite, publishes a version, rolls it out to a pilot and verifies the result before wider promotion.

**Parent.** [[GOAL-001-durable-recoverable-agents-that-people-talk-to]].

## Impact

- **Addressed stakeholders:** [[STK-003-agent-builder]], [[STK-004-tenant-administrator]], [[STK-005-operator]].
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> Define the reference change, start/end timestamps and treatment of approval or queue delays. Baseline, target and horizon remain open.
