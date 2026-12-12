---
id: FR-112
type: functional-requirement
title: "Evaluate candidates and remediate regressions"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-009-dependency-aware-agent-delivery]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: story
parent: ["[[FR-013-roll-out-promote-pause-and-roll-back-a-release-by-cohort]]"]
building-blocks: ["[[BB-012-rollouts-and-environments]]","[[BB-016-engine-role]]"]
priority: Should
lane: platform
order:
goal: ["[[GOAL-008-safe-and-reproducible-agent-changes]]"]
delivery:
delivery-checked:
---

# Evaluate candidates and remediate regressions

## Story

As a [[STK-004-tenant-administrator]] I want **to evaluate candidates against durable evidence during rollout**, so that **I can detect poor agent outcomes even when workers are healthy**.

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given a policy and a candidate, when analysis runs, then it records technical health, agent quality, safety, latency and cost measures scoped to the exact candidate, generation, cohort and window.
- Given insufficient samples, inconclusive data or an unavailable provider, when a gate is evaluated, then it pauses or retries rather than passing.
- Given a confirmed regression, when remediation runs, then it aborts or rolls back only to an admissible stable revision; if none exists it pauses and escalates. Superseded evidence cannot advance a newer rollout.

## Hierarchy

- **Parent:** [[FR-013-roll-out-promote-pause-and-roll-back-a-release-by-cohort]].
- **Children:** none.

> [!note] Target requirement; implementation tracked by [robotelos issue 450](https://github.com/robotelos/robotelos/issues/450). Open design points: [[ISS-002-confirm-effective-revision-and-quality-targets]].

## History
