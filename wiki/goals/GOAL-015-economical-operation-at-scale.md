---
id: GOAL-015
type: goal
title: "Economical operation at scale"
status: draft
created: 2026-12-15
updated: 2026-12-15
sources: ["[[raw/sources/SRC-011-purposeful-autonomy-platform-vision]]"]
related: ["[[FR-107-run-trusted-agent-work-in-shared-pools-without-per-user-workloads]]","[[QR-026-idle-logical-agents-consume-no-dedicated-execution-compute]]","[[QR-013-one-noisy-principal-does-not-starve-others]]"]
tags: [goal]
stereotype: objective
beneficiary: ["[[STK-004-tenant-administrator]]","[[STK-005-operator]]"]
short-title:
parent: ["[[GOAL-001-durable-recoverable-agents-that-people-talk-to]]"]
metric: "Infrastructure cost per verified completed goal under a defined concurrency and idle-agent workload."
baseline:
target:
horizon:
---

# Economical operation at scale

## Objective

- **Purpose.** Support many logical agents and concurrent users without permanently assigning compute to every idle identity; enforce workload-appropriate isolation.
- **Advantage.** Organizations operate assistants and enterprise agents economically while preserving security and latency requirements.
- **Metric.** Infrastructure cost per verified completed goal under a defined concurrency and idle-agent workload.

**Parent.** [[GOAL-001-durable-recoverable-agents-that-people-talk-to]].

## Impact

- **Addressed stakeholders:** [[STK-004-tenant-administrator]], [[STK-005-operator]].
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> Report active/idle CPU and memory, p95/p99 latency, saturation and isolation overhead alongside cost. No assumed capacity or SLO; measure baseline before setting target and horizon.
