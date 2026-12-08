---
id: GOAL-003
type: goal
title: Continue any conversation on any client
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-006-robotelos-quality-documents-2026-12-08]]", "[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: ["[[QR-008-a-command-is-applied-at-most-once]]", "[[QR-009-exactly-one-reply-per-turn]]"]
tags: [goal]
stereotype: objective
beneficiary: ["[[STK-002-customer-or-represented-party]]"]
short-title:
parent: ["[[GOAL-001-durable-recoverable-agents-that-people-talk-to]]"]
metric: "two-client attach scenario passes with identical committed state"
baseline: "not stated"
target: "passes on every main run"
horizon: "first release v0.1.0"
---

# Continue any conversation on any client

## Objective

- **Purpose.** A conversation continues on another client without loss or repetition
- **Advantage.** Customers switch devices and channels freely
- **Metric.** two-client attach scenario passes with identical committed state (origin: PRD acceptance outcome 5).

**Parent.** [[GOAL-001-durable-recoverable-agents-that-people-talk-to]].

## Impact

- **Addressed stakeholders:** [[STK-002-customer-or-represented-party]].
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> No horizon in the sources.

> [!assumption]
> Horizon "first release v0.1.0" is proposed from [ADR 0037](https://github.com/robotelos/robotelos/blob/main/docs/adr/0037-release-versioning-and-publishing.md) (first release v0.1.0; the voice gateway is not part of it). Not confirmed by the owner.
