---
id: FR-111
type: functional-requirement
title: "Check dependency readiness in target fleets"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-009-dependency-aware-agent-delivery]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: story
parent: ["[[FR-013-roll-out-promote-pause-and-roll-back-a-release-by-cohort]]"]
building-blocks: ["[[BB-011-release-compiler]]","[[BB-012-rollouts-and-environments]]","[[BB-013-fleet-sync]]","[[BB-016-engine-role]]"]
priority: Must
lane: platform
order:
goal: ["[[GOAL-008-safe-and-reproducible-agent-changes]]"]
delivery:
delivery-checked:
---

# Check dependency readiness in target fleets

## Story

As a [[STK-005-operator]] I want **to see readiness of the exact candidate dependencies in each required fleet**, so that **I can prevent unusable agent revisions from receiving traffic**.

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given a candidate references a credential version absent in a required fleet, when readiness is assessed, then that fleet is unresolved and progression is blocked under the target policy.
- Given available endpoints and credentials, when a safe validation runs, then auth, required permissions, tool contracts and runtime compatibility are checked or explicitly reported as unverified.
- Given a stale observation, when it is received, then it cannot establish readiness for a newer generation.

## Hierarchy

- **Parent:** [[FR-013-roll-out-promote-pause-and-roll-back-a-release-by-cohort]].
- **Children:** none.

> [!note] Target requirement; implementation tracked by [robotelos issue 450](https://github.com/robotelos/robotelos/issues/450). Open design points: [[ISS-002-confirm-effective-revision-and-quality-targets]].

## History
