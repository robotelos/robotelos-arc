---
id: GOAL-014
type: goal
title: "Autonomy remains under human and organizational control"
status: draft
created: 2026-12-15
updated: 2026-12-15
sources: ["[[raw/sources/SRC-011-purposeful-autonomy-platform-vision]]"]
related: ["[[FR-019-approve-the-exact-effect-before-it-happens]]","[[FR-109-authorize-privileged-actions-at-the-trusted-dispatch-boundary]]","[[FR-110-use-third-party-credentials-only-through-trusted-call-adapters]]","[[QR-027-revoked-or-stale-authority-cannot-authorize-new-effects]]"]
tags: [goal]
stereotype: objective
beneficiary: ["[[STK-002-customer-or-represented-party]]","[[STK-004-tenant-administrator]]","[[STK-005-operator]]"]
short-title:
parent: ["[[GOAL-001-durable-recoverable-agents-that-people-talk-to]]"]
metric: "Unauthorized new effects in the adversarial authorization and recovery suite."
baseline:
target:
horizon:
---

# Autonomy remains under human and organizational control

## Objective

- **Purpose.** Agents act within explicitly delegated authority, keep consequential effects reviewable, and support revocation, suspension and cancellation.
- **Advantage.** Customers and administrators can trust autonomous work with sensitive data and real-world consequences.
- **Metric.** Unauthorized new effects in the adversarial authorization and recovery suite.

**Parent.** [[GOAL-001-durable-recoverable-agents-that-people-talk-to]].

## Impact

- **Addressed stakeholders:** [[STK-002-customer-or-represented-party]], [[STK-004-tenant-administrator]], [[STK-005-operator]].
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> Proposed acceptance: zero unauthorized effects in the defined suite, with explicit handling of in-flight or unknown outcomes. Baseline and release horizon remain open; the proposal is not evidence of universal security.
