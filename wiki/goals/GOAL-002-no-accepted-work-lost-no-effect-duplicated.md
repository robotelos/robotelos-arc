---
id: GOAL-002
type: goal
title: No accepted work lost, no effect duplicated
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-006-robotelos-quality-documents-2026-12-08]]", "[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: ["[[QR-001-accepted-work-survives-restarts-and-lost-clients]]", "[[QR-002-no-duplicated-or-guessed-external-effects]]", "[[QR-009-exactly-one-reply-per-turn]]"]
tags: [goal]
stereotype: objective
beneficiary: ["[[STK-005-operator]]", "[[STK-002-customer-or-represented-party]]"]
short-title:
parent: ["[[GOAL-001-durable-recoverable-agents-that-people-talk-to]]"]
metric: "duplicate or lost effects in the fault-injection suite"
baseline: "not measured as one number"
target: "0"
horizon: "first release v0.1.0"
---

# No accepted work lost, no effect duplicated

## Objective

- **Purpose.** Accepted work and its external effects survive every failure
- **Advantage.** Operators recover without double bookings or guessed outcomes
- **Metric.** duplicate or lost effects in the fault-injection suite (origin: PRD acceptance outcome 6).

**Parent.** [[GOAL-001-durable-recoverable-agents-that-people-talk-to]].

## Impact

- **Addressed stakeholders:** [[STK-005-operator]], [[STK-002-customer-or-represented-party]].
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> No horizon in the sources.

> [!assumption]
> Horizon "first release v0.1.0" is proposed from [ADR 0037](https://github.com/robotelos/robotelos/blob/main/docs/adr/0037-release-versioning-and-publishing.md) (first release v0.1.0; the voice gateway is not part of it). Not confirmed by the owner.
