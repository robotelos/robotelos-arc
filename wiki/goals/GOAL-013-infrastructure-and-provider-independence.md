---
id: GOAL-013
type: goal
title: "Infrastructure and provider independence"
status: draft
created: 2026-12-15
updated: 2026-12-15
sources: ["[[raw/sources/SRC-011-purposeful-autonomy-platform-vision]]"]
related: ["[[GOAL-005-install-and-run-fully-self-hosted]]","[[FR-006-run-robotelos-self-hosted]]","[[SOL-013-workload-specific-isolation-and-trusted-capability-enforcement]]"]
tags: [goal]
stereotype: objective
beneficiary: ["[[STK-004-tenant-administrator]]","[[STK-005-operator]]","[[STK-006-integrator]]"]
short-title:
parent: ["[[GOAL-001-durable-recoverable-agents-that-people-talk-to]]"]
metric: "Number of independently deployable reference profiles passing the same domain conformance suite."
baseline:
target:
horizon:
---

# Infrastructure and provider independence

## Objective

- **Purpose.** Organizations can choose hosting, models, capabilities, transports and execution providers without changing domain semantics. Kubernetes is a supported option, not mandatory for all workloads.
- **Advantage.** Organizations retain data sovereignty and deployment choice across cloud, on-premises, edge and standalone environments.
- **Metric.** Number of independently deployable reference profiles passing the same domain conformance suite.

**Parent.** [[GOAL-001-durable-recoverable-agents-that-people-talk-to]].

## Impact

- **Addressed stakeholders:** [[STK-004-tenant-administrator]], [[STK-005-operator]], [[STK-006-integrator]].
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> Proposed reference profiles include Kubernetes and a non-Kubernetes standalone deployment; model and provider replacement are related conformance checks. Exact profiles, target and release horizon require review.
