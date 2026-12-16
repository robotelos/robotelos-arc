---
id: FR-136
type: functional-requirement
title: "Use a reference personal assistant through public interfaces"
status: draft
created: 2026-12-16
updated: 2026-12-16
sources: ["[[raw/sources/SRC-014-persistent-personal-assistant-experience]]"]
related: ["[[FR-009-work-and-inspect-in-the-web-console]]","[[FR-059-add-an-execution-explorer-backed-by-authoritative-execution]]","[[FR-061-build-a-reusable-agent-activity-transcript-and-execution-tim]]","[[FR-065-expose-execution-artifacts-and-evidence-in-a-secure-workspac]]","[[FR-067-compose-a-resizable-conversation-and-execution-workspace]]","[[FR-018-decompose-a-goal-into-tasks-and-delegate-within-an-attenuate]]"]
tags: [functional-requirement, issue-598]
stereotype: agile
level: story
parent: ["[[FR-126-provide-a-persistent-personal-assistant-interaction-profile]]"]
building-blocks: []
priority: Should
lane: platform
order:
goal: ["[[GOAL-021-continuous-and-proactive-personal-assistant-experience]]","[[GOAL-016-an-open-ecosystem-of-reusable-agent-capabilities]]","[[GOAL-017-continuous-evidence-based-agent-improvement]]"]
delivery:
delivery-checked:
---

# Use a reference personal assistant through public interfaces

## Story

As a [[STK-002-customer-or-represented-party]] I want **to use a reference assistant built with the same public interfaces as customers**, so that **I can validate the complete experience and reuse the integration patterns**.

Issue: [robotelos#598](https://github.com/robotelos/robotelos/issues/598).

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Reference UI has primary conversation, activities, approvals, artifacts, memory, responsibilities, schedules and notification settings using documented public APIs and SDKs.
- A deterministic multi-day journey exercises concurrent tasks, offline updates, memory correction, authorized event activation, channel handover and release continuity; failures, duplicate events and access denials are covered.
- Developer playground, session, group and task/A2A flows retain their existing semantics; no private UI-only execution path.

## Hierarchy

- **Parent:** [[FR-126-provide-a-persistent-personal-assistant-interaction-profile]].
- **Children:** none.

> [!note] Target requirement. Delivery and policy choices remain subject to the linked issue and [[SOL-016-persistent-agent-centric-interaction-and-proactive-communication]].
