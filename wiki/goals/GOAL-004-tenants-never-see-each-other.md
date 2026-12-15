---
id: GOAL-004
type: goal
title: Tenants never see each other
status: draft
created: 2026-12-08
updated: 2026-12-15
sources: ["[[raw/sources/SRC-006-robotelos-quality-documents-2026-12-08]]","[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]","[[raw/sources/SRC-011-purposeful-autonomy-platform-vision]]"]
related: ["[[QR-003-tenant-isolation]]","[[GOAL-014-autonomy-remains-under-human-and-organizational-control]]"]
tags: [goal]
stereotype: objective
beneficiary: ["[[STK-004-tenant-administrator]]"]
short-title:
parent: ["[[GOAL-001-durable-recoverable-agents-that-people-talk-to]]"]
metric: "cross-tenant access in the row-security and replay tests"
baseline: "0 in existing pgTAP tests"
target: "0, including pooled-connection reuse and background jobs"
horizon: "first release v0.1.0"
---

# Tenants never see each other

## Objective

- **Purpose.** No tenant can read or change another tenant's data
- **Advantage.** Tenant administrators can host many customers on one platform
- **Metric.** cross-tenant access in the row-security and replay tests (origin: PRD acceptance outcome 2).

**Parent.** [[GOAL-001-durable-recoverable-agents-that-people-talk-to]].

## Impact

- **Addressed stakeholders:** [[STK-004-tenant-administrator]].
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> None. The horizon was proposed from ADR 0037 and confirmed by the owner on 2026-12-08.

Account isolation remains the existing measured objective. Same-account principal isolation and governed sharing belong to the broader authority objective [[GOAL-014-autonomy-remains-under-human-and-organizational-control]].
