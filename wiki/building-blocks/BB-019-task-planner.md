---
id: BB-019
type: building-block
title: Task Planner
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-005-robotelos-target-architecture-deployment-charts-and-binaries]]"]
related: []
tags: [building-block]
parent: "[[BB-016-engine-role]]"
drivers: ["[[QR-004-the-model-cannot-grant-authority]]"]
decisions: ["[[DR-029-typed-ports-derivation-and-progressive-disclosure]]"]
uses: ["[[BB-020-behavior-tree]]"]
location: "runtime/dataplane/planning/taskplanner"
state: current
superseded-by:
---

# Task Planner

> follows [[arc42]] (section 5, black box)

## Purpose / Responsibility

Selects capabilities from an index, plans, derives over typed ports, validates and revises the plan.

## Interfaces

Covered by `uses:` and the decision records.

## Open issues

None.
