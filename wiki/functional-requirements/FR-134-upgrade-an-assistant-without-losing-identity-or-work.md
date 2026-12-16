---
id: FR-134
type: functional-requirement
title: "Upgrade an assistant without losing its identity or work"
status: draft
created: 2026-12-16
updated: 2026-12-16
sources: ["[[raw/sources/SRC-014-persistent-personal-assistant-experience]]"]
related: ["[[FR-117-version-and-lock-agent-dependencies]]","[[FR-120-roll-out-effective-agent-revisions]]","[[FR-123-revoke-credentials-without-a-rollout]]"]
tags: [functional-requirement, issue-593]
stereotype: agile
level: story
parent: ["[[FR-126-provide-a-persistent-personal-assistant-interaction-profile]]"]
building-blocks: []
priority: Must
lane: platform
order:
goal: ["[[GOAL-008-organizations-own-the-entire-agent-lifecycle]]","[[GOAL-002-no-accepted-work-lost-no-effect-duplicated]]","[[GOAL-021-continuous-and-proactive-personal-assistant-experience]]"]
delivery:
delivery-checked:
---

# Upgrade an assistant without losing its identity or work

## Story

As a [[STK-002-customer-or-represented-party]] I want **to continue using the same assistant as its definition evolves**, so that **updates do not force a new identity or lose ongoing work**.

Issue: [robotelos#593](https://github.com/robotelos/robotelos/issues/593).

**Acceptance criteria.** > follows [[acceptance-criteria]]

- After an authorized upgrade, the logical assistant address, relevant memory and interaction continuity persist.
- Accepted runs retain their exact pinned effective configuration subject to current authority and revocation; new work follows an explicitly approved release selection policy.
- Test rollback, withdrawn revision and stale client cases. No implementation may silently change existing conversation pinning; resolve ADR with #450 first.

## Hierarchy

- **Parent:** [[FR-126-provide-a-persistent-personal-assistant-interaction-profile]].
- **Children:** none.

> [!note] Target requirement. Delivery and policy choices remain subject to the linked issue and [[SOL-016-persistent-agent-centric-interaction-and-proactive-communication]].
