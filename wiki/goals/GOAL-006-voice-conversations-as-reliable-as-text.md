---
id: GOAL-006
type: goal
title: Voice conversations as reliable as text
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-006-robotelos-quality-documents-2026-12-08]]", "[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: ["[[QR-010-voice-turns-answer-quickly]]", "[[QR-011-barge-in-stops-the-agent-at-once]]", "[[QR-012-speech-is-understood-correctly]]"]
tags: [goal]
stereotype: objective
beneficiary: ["[[STK-002-customer-or-represented-party]]"]
short-title:
parent: ["[[GOAL-001-durable-recoverable-agents-that-people-talk-to]]"]
metric: "voice gates Q1 to Q6 on the voice chain"
baseline: "gate Q6 not yet passing three consecutive main runs (issue 213)"
target: "all gates pass on three consecutive main runs"
horizon: "the first release that ships the voice gateway (not v0.1.0)"
---

# Voice conversations as reliable as text

## Objective

- **Purpose.** Voice calls are understood correctly and answered quickly
- **Advantage.** Customers can use the phone as their channel
- **Metric.** voice gates Q1 to Q6 on the voice chain (origin: voice-quality-test-plan.md; issue 213).

**Parent.** [[GOAL-001-durable-recoverable-agents-that-people-talk-to]].

## Impact

- **Addressed stakeholders:** [[STK-002-customer-or-represented-party]].
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> No horizon in the sources.

> [!assumption]
> Horizon "the first release that ships the voice gateway (not v0.1.0)" is proposed from [ADR 0037](https://github.com/robotelos/robotelos/blob/main/docs/adr/0037-release-versioning-and-publishing.md) (first release v0.1.0; the voice gateway is not part of it). Not confirmed by the owner.
