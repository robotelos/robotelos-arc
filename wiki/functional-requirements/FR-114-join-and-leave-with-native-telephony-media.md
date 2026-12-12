---
id: FR-114
type: functional-requirement
title: "Join and leave with native telephony media"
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

# Join and leave with native telephony media

## Story

As a [[STK-006-integrator]] I want the agent to join an established IMS call using an external conference/media function and native audio, so that existing network media infrastructure can be reused.

**PROBLEM / GOAL**

An ordinary call must not require a separate WebRTC room or a new personal agent identity.

**Success metric(s).**

- Given an established call on a supported IMS profile, when activation is accepted, then negotiate a separate bidirectional agent media leg and prove audio in both directions without a LiveKit server or WebRTC.
- Given a valid removal or failed AI media connection, when cleanup completes, then the human call remains connected where the negotiated topology permits and orphan resources are released.
- Given a second supported IMS implementation, when the same AS is configured for it, then the same scenario runs without a vendor-specific core implementation.

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given an established call on a supported IMS profile, when activation is accepted, then negotiate a separate bidirectional agent media leg and prove audio in both directions without a LiveKit server or WebRTC.
- Given a valid removal or failed AI media connection, when cleanup completes, then the human call remains connected where the negotiated topology permits and orphan resources are released.
- Given a second supported IMS implementation, when the same AS is configured for it, then the same scenario runs without a vendor-specific core implementation.

**Scope.** In: the behaviour above; out: replacing the operator's MMTel TAS or IMS core, and universal interception of arbitrary calls.

## Hierarchy

- **Parent:** [[FR-112-invite-a-personal-agent-into-an-ongoing-call]].
- **Children:** none.

> [!note] Open points
> IMS/ISC and media interface support must be demonstrated; Asterisk-only success is not IMS conformance.

## History

Proposed in [implementation epic #449](https://github.com/robotelos/robotelos/issues/449).
