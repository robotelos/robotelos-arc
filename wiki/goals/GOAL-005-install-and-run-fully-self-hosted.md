---
id: GOAL-005
type: goal
title: Install and run fully self-hosted
status: draft
created: 2026-12-08
updated: 2026-12-15
sources: ["[[raw/sources/SRC-006-robotelos-quality-documents-2026-12-08]]","[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]","[[raw/sources/SRC-011-purposeful-autonomy-platform-vision]]"]
related: ["[[GOAL-013-infrastructure-and-provider-independence]]"]
tags: [goal]
stereotype: objective
beneficiary: ["[[STK-005-operator]]"]
short-title:
parent: ["[[GOAL-001-durable-recoverable-agents-that-people-talk-to]]"]
metric: "calls to vendor-operated services during a documented on-premises install"
baseline: "not verified on a live cluster"
target: "0"
horizon: "first release v0.1.0"
---

# Install and run fully self-hosted

## Objective

- **Purpose.** The platform installs on infrastructure the organization controls
- **Advantage.** Operators keep customer work out of vendor services
- **Metric.** calls to vendor-operated services during a documented on-premises install (origin: PRD acceptance outcome 8; delivery step 8).

**Parent.** [[GOAL-001-durable-recoverable-agents-that-people-talk-to]].

## Impact

- **Addressed stakeholders:** [[STK-005-operator]].
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> None. The horizon was proposed from ADR 0037 and confirmed by the owner on 2026-12-08.

Self-hosting without mandatory vendor-operated services is distinct from the broader infrastructure and provider portability objective [[GOAL-013-infrastructure-and-provider-independence]]. The existing horizon is unchanged.
