---
id: FR-110
type: functional-requirement
title: "Roll out effective agent revisions"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-009-dependency-aware-agent-delivery]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: story
parent: ["[[FR-013-roll-out-promote-pause-and-roll-back-a-release-by-cohort]]"]
building-blocks: ["[[BB-012-rollouts-and-environments]]","[[BB-013-fleet-sync]]","[[BB-016-engine-role]]"]
priority: Must
lane: platform
order:
goal: ["[[GOAL-008-safe-and-reproducible-agent-changes]]"]
delivery:
delivery-checked:
---

# Roll out effective agent revisions

## Story

As a [[STK-004-tenant-administrator]] I want **to roll out and roll back the exact effective agent revision**, so that **I can reverse a dependency-only regression through the same agent rollout**.

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given stable and candidate share an artifact but have different dependency locks, when canary admission occurs, then each new execution pins exactly one complete revision; an existing run retains its lock on resume.
- Given a rollback to an admissible prior revision, when it takes effect, then new admissions use the old endpoint and credential version without Kubernetes redeployment.
- Given a missing or revoked dependency or unmet destination promotion policy, when a candidate is selected, then activation is blocked; existing gates cannot be bypassed.

## Hierarchy

- **Parent:** [[FR-013-roll-out-promote-pause-and-roll-back-a-release-by-cohort]].
- **Children:** none.

> [!note] Target requirement; implementation tracked by [robotelos issue 450](https://github.com/robotelos/robotelos/issues/450). Open design points: [[ISS-002-confirm-effective-revision-and-quality-targets]].

## History
