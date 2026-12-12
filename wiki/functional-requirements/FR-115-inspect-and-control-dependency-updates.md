---
id: FR-115
type: functional-requirement
title: "Inspect and control dependency updates"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-009-dependency-aware-agent-delivery]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: story
parent: ["[[FR-001-manage-agents-and-releases-declaratively]]"]
building-blocks: ["[[BB-010-resource-management]]","[[BB-011-release-compiler]]","[[BB-012-rollouts-and-environments]]","[[BB-006-web-ui]]","[[BB-007-cli]]","[[BB-008-mcp-server]]"]
priority: Should
lane: platform
order:
goal: ["[[GOAL-008-safe-and-reproducible-agent-changes]]"]
delivery:
delivery-checked:
---

# Inspect and control dependency updates

## Story

As a [[STK-004-tenant-administrator]] I want **to inspect dependency diffs and select candidate update policies**, so that **I can use the same release workflow in automation and the console**.

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given a dependency edit, when an authorized person inspects impact, then API, CLI, UI and MCP expose consistent affected revisions, version IDs, diffs and readiness reasons without secret values.
- Given automation is enabled, when a candidate is created or evaluated, then the environment-owned promotion policy still controls production admission.

## Hierarchy

- **Parent:** [[FR-001-manage-agents-and-releases-declaratively]].
- **Children:** none.

> [!note] Target requirement; implementation tracked by [robotelos issue 450](https://github.com/robotelos/robotelos/issues/450). Open design points: [[ISS-002-confirm-effective-revision-and-quality-targets]].

## History
