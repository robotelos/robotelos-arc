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

As a [[STK-006-integrator]] I want to connect the assistant to the existing telephone media path and remove it independently, so that I can reuse the network's conferencing and media resources without operating a mandatory WebRTC service.

**PROBLEM / GOAL**

The operator may already provide an MRF or conference focus. Robotelos needs an agent media endpoint, not another full conference mixer. A control-plane success response is not proof that audio works.

**Success metric(s).**

The native test demonstrates two-way human/assistant audio, assistant removal, continued human audio and resource cleanup without a LiveKit server. See [[QR-030-ai-failure-does-not-end-the-human-call]] and [[QR-033-the-same-ai-as-interoperates-with-two-ims-cores]].

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given an authorized activation on a supported topology, when the service adds the agent, then a negotiated bidirectional media leg is established using the external conference/media provider and native RTP or SRTP. The service reports media ready after both directions are enabled for the authorized leg under the declared profile. Lab acceptance verifies decoded audio independently at both ends.
- Given both humans are speaking in turn, when the assistant is active, then it receives permitted human audio and its own output is not fed back into recognition; mixed input is explicitly unattributed unless a verified source identity is available.
- Given the agent speaks or a person interrupts it, when the voice session handles the event, then the assistant stops queued playout and the native profile reports the available playout evidence. Heard-state reporting must reflect what the transport can verify.
- Given a supported conference conversion intentionally replaces or renegotiates human dialogs, when the migration succeeds, then the logical human call remains connected without redial, the replacement legs are correlated, and human media continuity meets [[QR-030-ai-failure-does-not-end-the-human-call]]. A failed or partial migration follows the declared compensation policy.
- Given removal, failure of only the AI leg, or a partial join, when cleanup or compensation completes, then the human call is retained on the supported topology and the AI resources are removed or reconciled.
- Given the native profile is started without a LiveKit server or WebRTC connectivity, when the complete join/speech/leave scenario runs, then it succeeds while existing WebRTC channels remain unchanged.

**Scope.** Native agent media leg, conference control, negotiated media and transport capability reporting. Excludes an in-house carrier MRF, universal codec support or handset certification.

## Hierarchy

- **Parent:** [[FR-112-invite-a-personal-agent-into-an-ongoing-call]].
- **Children:** none.

> [!note] Open points
> The first lab uses Asterisk ARI with fixed G.711 parameters for its External Media leg. The IMS profile defines separate SDP negotiation and media security requirements where applicable.

## History

Proposed in [implementation epic #449](https://github.com/robotelos/robotelos/issues/449).
