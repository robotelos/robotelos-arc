---
id: FR-112
type: functional-requirement
title: "Invite a personal agent into an ongoing call"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-010-vendor-neutral-ims-assistant-issue-449]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: feature
parent: ["[[FR-007-talk-to-agents-by-voice]]"]
building-blocks: ["[[BB-009-voice-gateway]]"]
priority: Should
lane: backbone
order:
goal: ["[[GOAL-006-voice-conversations-as-reliable-as-text]]"]
delivery:
delivery-checked:
---

# Invite a personal agent into an ongoing call

## Story

As a [[STK-002-customer-or-represented-party]] I want to invite and dismiss my personal agent during a normal telephone call so that it can help us without ending the conversation.

**PROBLEM / GOAL**

An ordinary call must not require a separate WebRTC room or a new personal agent identity.

**Success metric(s).**

- Given an established A–B call, when A explicitly activates an authorized agent, then that agent joins the same call as a third participant and can exchange audio with the humans.
- Given the agent is participating, when A dismisses it, then only the agent leg is removed and A–B communication continues.

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given an established A–B call, when A explicitly activates an authorized agent, then that agent joins the same call as a third participant and can exchange audio with the humans.
- Given the agent is participating, when A dismisses it, then only the agent leg is removed and A–B communication continues.

**Scope.** In: the behaviour above; out: replacing the operator's MMTel TAS or IMS core, and universal interception of arbitrary calls.

## Hierarchy

- **Parent:** [[FR-007-talk-to-agents-by-voice]].
- **Children:** [[FR-113-authorize-and-bind-a-personal-agent]], [[FR-114-join-and-leave-with-native-telephony-media]], [[FR-115-continue-authorized-work-after-the-call]].

> [!note] Open points
> Exact activation mechanism and service-chain placement are subject to an operator profile; the MVP uses an authenticated API.

## History

Proposed in [implementation epic #449](https://github.com/robotelos/robotelos/issues/449).
