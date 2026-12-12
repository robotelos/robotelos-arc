---
id: FR-113
type: functional-requirement
title: "Revoke credentials without a rollout"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-009-dependency-aware-agent-delivery]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: story
parent: ["[[FR-008-manage-secrets-and-credentials-safely]]"]
building-blocks: ["[[BB-010-resource-management]]","[[BB-012-rollouts-and-environments]]","[[BB-013-fleet-sync]]","[[BB-016-engine-role]]"]
priority: Must
lane: platform
order:
goal: ["[[GOAL-008-safe-and-reproducible-agent-changes]]"]
delivery:
delivery-checked:
---

# Revoke credentials without a rollout

## Story

As a [[STK-004-tenant-administrator]] I want **to revoke a compromised credential independently of agent rollout**, so that **I can stop unsafe use without waiting for candidate delivery**.

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given a revoked credential version, when a fleet receives and applies revocation, then subsequent resolutions fail closed even for pinned runs and caches invalidate.
- Given a revoked version is pinned by a rollback target, when rollback is requested, then it is refused and affected revisions are reported.
- Given ordinary OAuth, STS or certificate renewal or KEK rewrap without a logical credential change, when renewal occurs, then no new agent revision is required.

## Hierarchy

- **Parent:** [[FR-008-manage-secrets-and-credentials-safely]].
- **Children:** none.

> [!note] Target requirement; implementation tracked by [robotelos issue 450](https://github.com/robotelos/robotelos/issues/450). Open design points: [[ISS-002-confirm-effective-revision-and-quality-targets]].

## History
