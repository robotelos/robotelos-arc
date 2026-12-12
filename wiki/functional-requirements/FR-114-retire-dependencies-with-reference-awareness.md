---
id: FR-114
type: functional-requirement
title: "Retire dependencies with reference awareness"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-009-dependency-aware-agent-delivery]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: story
parent: ["[[FR-001-manage-agents-and-releases-declaratively]]"]
building-blocks: ["[[BB-010-resource-management]]","[[BB-011-release-compiler]]","[[BB-012-rollouts-and-environments]]","[[BB-016-engine-role]]"]
priority: Should
lane: platform
order:
goal: ["[[GOAL-008-safe-and-reproducible-agent-changes]]"]
delivery:
delivery-checked:
---

# Retire dependencies with reference awareness

## Story

As a [[STK-004-tenant-administrator]] I want **to know which revisions and active executions still need an old dependency**, so that **I can retire unused versions without breaking safe rollback or durable work**.

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given a version is still required by stable/candidate, retained rollback or an eligible in-flight run, when ordinary retirement is requested, then the platform reports references and blocks unsafe deletion.
- Given mandatory erasure or emergency revocation, when applied, then security policy takes precedence over ordinary retention and affected revisions are marked unusable.

## Hierarchy

- **Parent:** [[FR-001-manage-agents-and-releases-declaratively]].
- **Children:** none.

> [!note] Target requirement; implementation tracked by [robotelos issue 450](https://github.com/robotelos/robotelos/issues/450). Open design points: [[ISS-002-confirm-effective-revision-and-quality-targets]].

## History
