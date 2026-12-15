---
id: GOAL-002
type: goal
title: "Reliable recovery without lost work or duplicate effects"
status: draft
created: 2026-12-08
updated: 2026-12-15
sources: ["[[raw/sources/SRC-006-robotelos-quality-documents-2026-12-08]]","[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]","[[raw/sources/SRC-011-purposeful-autonomy-platform-vision]]","[[raw/sources/SRC-012-goal-readability-and-architecture-review]]"]
related: ["[[QR-001-accepted-work-survives-restarts-and-lost-clients]]","[[QR-002-no-duplicated-or-guessed-external-effects]]","[[QR-009-exactly-one-reply-per-turn]]","[[GOAL-009-agents-reliably-achieve-desired-outcomes]]","[[GOAL-014-autonomy-remains-under-human-and-organizational-control]]"]
tags: [goal]
stereotype: objective
beneficiary: ["[[STK-005-operator]]", "[[STK-002-customer-or-represented-party]]"]
short-title:
parent: ["[[GOAL-001-durable-recoverable-agents-that-people-talk-to]]"]
metric: "Number of lost accepted work items plus duplicate or lost external effects in the fault-injection suite"
baseline: "not measured as one number"
target: "0"
horizon: "first release v0.1.0"
---

# Reliable recovery without lost work or duplicate effects

## Objective

- **Purpose.** Accepted work continues after supported failures. The platform records whether an external action succeeded, failed or remains unknown rather than guessing.
- **Advantage.** Customers do not have to repeat accepted requests, and operators can recover without creating duplicate bookings or payments.
- **Metric.** Number of lost accepted work items plus duplicate or lost external effects in the fault-injection suite.

**Example.** A restaurant accepts a booking just before a worker crashes. The replacement resumes the same operation and checks the receipt instead of creating another booking.

**Parent.** [[GOAL-001-durable-recoverable-agents-that-people-talk-to]].

## Impact

- **Addressed stakeholders:** [[STK-005-operator]], [[STK-002-customer-or-represented-party]].
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> Count lost accepted work and duplicate or lost effects separately within the existing zero-failure target. An unknown outcome stays visible until evidence resolves it; no universal exactly-once guarantee is implied. Existing target and horizon retained from the owner-confirmed 2026-12-08 baseline.
