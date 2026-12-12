---
id: FR-108
type: functional-requirement
title: "Identify agents affected by dependency changes"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-009-dependency-aware-agent-delivery]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: story
parent: ["[[FR-001-manage-agents-and-releases-declaratively]]"]
building-blocks: ["[[BB-010-resource-management]]","[[BB-011-release-compiler]]"]
priority: Must
lane: platform
order:
goal: ["[[GOAL-008-safe-and-reproducible-agent-changes]]"]
delivery:
delivery-checked:
---

# Identify agents affected by dependency changes

## Story

As a [[STK-004-tenant-administrator]] I want **to see which agents and environments a dependency edit affects**, so that **I do not overlook indirect consumers or change unrelated deployments**.

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given two agents share a dependency transitively and a third is unrelated, when its version changes, then only affected agent/environment pairs are returned.
- Given an explicit environment binding shadows an all-environment binding, when the latter changes, then only environments with changed effective resolution are affected.
- Given pinned and follow-update selectors, when a new version appears, then pinned consumers are reported without silently replacing their pins.

## Hierarchy

- **Parent:** [[FR-001-manage-agents-and-releases-declaratively]].
- **Children:** none.

> [!note] Target requirement; implementation tracked by [robotelos issue 450](https://github.com/robotelos/robotelos/issues/450). Open design points: [[ISS-002-confirm-effective-revision-and-quality-targets]].

## History
