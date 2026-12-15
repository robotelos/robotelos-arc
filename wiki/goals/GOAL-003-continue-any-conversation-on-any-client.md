---
id: GOAL-003
type: goal
title: Continue any conversation on any client
status: draft
created: 2026-12-08
updated: 2026-12-15
sources: ["[[raw/sources/SRC-006-robotelos-quality-documents-2026-12-08]]","[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]","[[raw/sources/SRC-011-purposeful-autonomy-platform-vision]]"]
related: ["[[QR-008-a-command-is-applied-at-most-once]]","[[QR-009-exactly-one-reply-per-turn]]","[[GOAL-012-seamless-native-multimodal-agent-experiences]]"]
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
> None. The horizon was proposed from ADR 0037 and confirmed by the owner on 2026-12-08.

This objective protects synchronized committed conversation state. The broader multimodal outcome is covered separately by [[GOAL-012-seamless-native-multimodal-agent-experiences]].
