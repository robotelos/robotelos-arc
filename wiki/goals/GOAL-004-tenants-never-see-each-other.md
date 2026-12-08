---
id: GOAL-004
type: goal
title: Tenants never see each other
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-006-robotelos-quality-documents-2026-12-08]]", "[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: ["[[QR-003-tenant-isolation]]"]
tags: [goal]
stereotype: objective
beneficiary: ["[[STK-004-tenant-administrator]]"]
short-title:
parent: ["[[GOAL-001-durable-recoverable-agents-that-people-talk-to]]"]
metric: "cross-tenant access in the row-security and replay tests"
baseline: "0 in existing pgTAP tests"
target: "0, including pooled-connection reuse and background jobs"
horizon: "not stated"
---

# Tenants never see each other

## Objective

- **Purpose.** No tenant can read or change another tenant's data
- **Advantage.** Tenant administrators can host many customers on one platform
- **Metric.** cross-tenant access in the row-security and replay tests (origin: PRD acceptance outcome 2).

**Parent.** see `parent:`.

## Impact

- **Addressed stakeholders:** see `beneficiary:`.
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> No horizon in the sources.
