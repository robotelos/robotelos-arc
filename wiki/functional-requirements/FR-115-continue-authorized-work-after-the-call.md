---
id: FR-115
type: functional-requirement
title: "Continue authorized work after the call"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-010-vendor-neutral-ims-assistant-issue-449]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: story
parent: ["[[FR-112-invite-a-personal-agent-into-an-ongoing-call]]"]
building-blocks: ["[[BB-009-voice-gateway]]"]
priority: Should
lane: backbone
order:
goal: ["[[GOAL-006-voice-conversations-as-reliable-as-text]]"]
delivery:
delivery-checked:
---

# Continue authorized work after the call

## Story

As a [[STK-002-customer-or-represented-party]] I want the agent to continue authorized tasks after I hang up, so that I can see the outcome in another channel.

**PROBLEM / GOAL**

An ordinary call must not require a separate WebRTC room or a new personal agent identity.

**Success metric(s).**

- Given a durable authorized goal created during a call, when that call ends, then terminate audio and participation but preserve the eligible goal and its effect identity.
- Given an authenticated client in another channel, when it resumes the authorized conversation, then it sees the committed progress through the conversation protocol without repeating external effects.
- Given an action requires approval or has no authority after hang-up, when execution resumes, then the existing engine enforces the policy.

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given a durable authorized goal created during a call, when that call ends, then terminate audio and participation but preserve the eligible goal and its effect identity.
- Given an authenticated client in another channel, when it resumes the authorized conversation, then it sees the committed progress through the conversation protocol without repeating external effects.
- Given an action requires approval or has no authority after hang-up, when execution resumes, then the existing engine enforces the policy.

**Scope.** In: the behaviour above; out: replacing the operator's MMTel TAS or IMS core, and universal interception of arbitrary calls.

## Hierarchy

- **Parent:** [[FR-112-invite-a-personal-agent-into-an-ongoing-call]].
- **Children:** none.

> [!note] Open points
> None.

## History

Proposed in [implementation epic #449](https://github.com/robotelos/robotelos/issues/449).
