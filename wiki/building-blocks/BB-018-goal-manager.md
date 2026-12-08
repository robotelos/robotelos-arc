---
id: BB-018
type: building-block
title: Goal Manager
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-005-robotelos-target-architecture-deployment-charts-and-binaries]]"]
related: []
tags: [building-block]
parent: "[[BB-016-engine-role]]"
drivers: []
decisions: ["[[DR-032-the-built-in-agent-is-a-platform-customer-the-engine-is-the]]"]
uses: ["[[BB-019-task-planner]]"]
location: "runtime/dataplane/internal/goals"
state: current
superseded-by:
---

# Goal Manager

> follows [[arc42]] (section 5, black box)

## Purpose / Responsibility

Goal state, criteria and lifecycle; one goal per run today.

## Interfaces

Covered by `uses:` and the decision records.

## Open issues

None.
