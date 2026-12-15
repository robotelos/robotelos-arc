---
id: GOAL-002
type: goal
title: No accepted work lost, no effect duplicated
status: draft
created: 2026-12-08
updated: 2026-12-15
sources: ["[[raw/sources/SRC-006-robotelos-quality-documents-2026-12-08]]","[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]","[[raw/sources/SRC-011-purposeful-autonomy-platform-vision]]"]
related: ["[[QR-001-accepted-work-survives-restarts-and-lost-clients]]","[[QR-002-no-duplicated-or-guessed-external-effects]]","[[QR-009-exactly-one-reply-per-turn]]","[[GOAL-009-agents-reliably-achieve-desired-outcomes]]","[[GOAL-014-autonomy-remains-under-human-and-organizational-control]]"]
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

- **Purpose.** Accepted work and its recorded external effects survive the supported failure scenarios
- **Advantage.** Operators recover without double bookings or guessed outcomes
- **Metric.** duplicate or lost effects in the fault-injection suite (origin: PRD acceptance outcome 6).

**Parent.** [[GOAL-001-durable-recoverable-agents-that-people-talk-to]].

## Impact

- **Addressed stakeholders:** [[STK-005-operator]], [[STK-002-customer-or-represented-party]].
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> None. The horizon was proposed from ADR 0037 and confirmed by the owner on 2026-12-08.

Goal durability is evaluated against supported fault scenarios; ambiguous effects stay UNKNOWN until evidence resolves them. No universal exactly-once claim is made.
