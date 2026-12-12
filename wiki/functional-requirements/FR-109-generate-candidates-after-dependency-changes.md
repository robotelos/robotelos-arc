---
id: FR-109
type: functional-requirement
title: "Generate candidates after dependency changes"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-009-dependency-aware-agent-delivery]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: story
parent: ["[[FR-001-manage-agents-and-releases-declaratively]]"]
building-blocks: ["[[BB-010-resource-management]]","[[BB-011-release-compiler]]","[[BB-012-rollouts-and-environments]]"]
priority: Must
lane: platform
order:
goal: ["[[GOAL-008-safe-and-reproducible-agent-changes]]"]
delivery:
delivery-checked:
---

# Generate candidates after dependency changes

## Story

As a [[STK-003-agent-builder]] I want **to have dependency changes produce candidate agent revisions**, so that **I can test the complete configuration without manually editing every agent**.

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given a committed URL or credential version change, when the dependency worker reconciles, then it creates or proposes one candidate per affected agent/environment according to policy, with causal provenance and a dependency diff.
- Given duplicate or reordered events or a worker restart, when reconciliation repeats, then candidates converge on the intended snapshot without changing the serving revision.
- Given an existing candidate or concurrent draft edit, when a newer dependency is observed, then the system fences or supersedes stale work and records the outcome rather than replacing an approved candidate silently.

## Hierarchy

- **Parent:** [[FR-001-manage-agents-and-releases-declaratively]].
- **Children:** none.

> [!note] Target requirement; implementation tracked by [robotelos issue 450](https://github.com/robotelos/robotelos/issues/450). Open design points: [[ISS-002-confirm-effective-revision-and-quality-targets]].

## History
