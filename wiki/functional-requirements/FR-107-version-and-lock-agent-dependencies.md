---
id: FR-107
type: functional-requirement
title: "Version and lock agent dependencies"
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

# Version and lock agent dependencies

## Story

As a [[STK-003-agent-builder]] I want **to publish an immutable effective agent revision**, so that **I can reproduce exactly which configuration was tested and served**.

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given an unchanged compiled artifact and a changed environment binding or credential version, when a candidate is built, then it has a distinct effective revision and digest covering exact non-secret version IDs.
- Given identical resolved dependencies and artifact, when compilation is repeated, then no duplicate effective revision is created.
- Given promotion into a different environment, when dependencies resolve, then the original artifact remains unchanged and the destination has its own explicit lock. No plaintext secret is in either artifact.

## Hierarchy

- **Parent:** [[FR-001-manage-agents-and-releases-declaratively]].
- **Children:** none.

> [!note] Target requirement; implementation tracked by [robotelos issue 450](https://github.com/robotelos/robotelos/issues/450). Open design points: [[ISS-002-confirm-effective-revision-and-quality-targets]].

## History
