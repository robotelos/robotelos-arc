---
id: FR-113
type: functional-requirement
title: "Authorize and bind a personal agent"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-010-vendor-neutral-ims-assistant-issue-449]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: story
parent: ["[[FR-112-invite-a-personal-agent-into-an-ongoing-call]]"]
building-blocks: ["[[BB-009-voice-gateway]]", "[[BB-002-data-plane]]"]
priority: Should
lane: backbone
order:
goal: ["[[GOAL-006-voice-conversations-as-reliable-as-text]]"]
delivery:
delivery-checked:
---

# Authorize and bind a personal agent

## Story

As a [[STK-002-customer-or-represented-party]] I want only my authorized personal assistant to act on my behalf, so that other callers cannot impersonate me, access my private data or use my capabilities without permission.

**PROBLEM / GOAL**

A caller's presented phone number, a shared conference and mixed speech are not proof of ownership or authorization. The service must distinguish network identity, account/agent access, participation consent and authority to perform actions.

**Success metric(s).**

Zero unauthorized activations or disclosures in the defined negative cases; at most one assistant participation for each logical activation. See [[QR-032-call-audio-and-private-agent-data-remain-authorized]].

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given an authenticated eligible subscriber, a known call membership and an authorized personal agent binding, when participation permissions are satisfied, then resolve the correct account, agent and call and admit the assistant.
- Given unknown or spoofed identity, wrong tenant, unentitled caller, missing consent or a stale activation grant, when activation is attempted, then reject it before audio reaches AI processing.
- Given a valid activation is retried or duplicated concurrently, when requests are reconciled, then return the same logical participation rather than creating duplicate agent legs.
- Given participation is revoked during an active call, when the service receives the authoritative revocation, then stop admission of new audio, stop assistant output and detach the assistant.
- Given mixed or unattributed speech asks for a privileged action or private result, when authority or audience cannot be established, then require a trusted confirmation or withhold the action/output; the model cannot grant access.

**Scope.** Subscriber-to-principal binding and permission enforcement; no implicit grant from call membership, caller ID, speech attribution or consent to participate. Retention/recording permission is separate.

## Hierarchy

- **Parent:** [[FR-112-invite-a-personal-agent-into-an-ongoing-call]].
- **Children:** none.

> [!note] Open points
> Exact subscriber identity source, entitlement and participant-consent policy are operator/profile decisions. Existing authorization and approval rules remain authoritative.

## History

Proposed in [implementation epic #449](https://github.com/robotelos/robotelos/issues/449).
