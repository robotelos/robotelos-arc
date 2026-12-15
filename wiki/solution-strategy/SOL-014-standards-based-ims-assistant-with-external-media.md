---
id: SOL-014
type: solution-strategy
title: "Standards-based IMS assistant with external media"
status: draft
created: 2026-12-12
updated: 2026-12-15
sources: ["[[raw/sources/SRC-010-vendor-neutral-ims-assistant-issue-449]]"]
related: []
tags: [solution-strategy]
drivers: ["[[FR-112-invite-a-personal-agent-into-an-ongoing-call]]","[[FR-113-authorize-and-bind-a-personal-agent]]","[[FR-114-join-and-leave-with-native-telephony-media]]","[[FR-115-continue-authorized-work-after-the-call]]","[[QR-030-ai-failure-does-not-end-the-human-call]]","[[QR-031-ims-integration-adds-bounded-latency]]","[[QR-032-call-audio-and-private-agent-data-remain-authorized]]","[[QR-033-the-same-ai-as-interoperates-with-two-ims-cores]]","[[CON-007-native-ims-does-not-require-a-vendor-ai-platform]]","[[CON-008-native-telephony-does-not-require-webrtc]]","[[QR-001-accepted-work-survives-restarts-and-lost-clients]]","[[QR-004-the-model-cannot-grant-authority]]","[[CON-005-adapters-never-redefine-domain-state]]","[[FR-116-integrate-the-ai-service-into-an-ims-network]]","[[QR-034-telephony-remains-available-under-ai-overload-and-drain]]"]
decisions: []
state: target
superseded-by:
---

# Standards-based IMS assistant with external media

> follows [[arc42]] (section 4)

**In short.** Add an optional Go AI IMS Application Server and a native RTP media adapter to the existing [[BB-009-voice-gateway]], retaining the [[BB-002-data-plane]] as authority for agent work. The operator's IMS and external media resources remain responsible for telecommunications and mixing. Two points are the owner's decisions in robotelos: an external mixer is the first topology ([ADR 0048](https://github.com/robotelos/robotelos/blob/main/docs/adr/0048-ims-assistant-participation-and-call-control.md)), and sipgo is the SIP library ([ADR 0051](https://github.com/robotelos/robotelos/blob/main/docs/adr/0051-sipgo-as-the-sip-library.md)). The other points of ADR 0048, including who runs the mixer, who owns participation and the call identity, were accepted with that document and were not reviewed one by one. No production path uses any of this yet. The rest of this page is a proposed target.

## Responsibility and integration boundary

| Part | Responsibility |
|---|---|
| Operator IMS / S-CSCF and existing MMTel services | Subscriber registration, network trust, iFC service ordering and ordinary call routing. The operator owns the telephony service. |
| Robotelos AI IMS Application Server (proposed) | Deterministic SIP/ISC service invocation, call/dialog correlation and conference control; no model on the signaling path. |
| Participation controller (accepted target, not built) | Owns the assistant's participation. It admits the assistant only with a grant from the data plane, call membership attested by the trusted network integration, and current consent of both people. Whether it runs inside the Application Server process or next to it is open ([#532](https://github.com/robotelos/robotelos/issues/532), [#542](https://github.com/robotelos/robotelos/issues/542)). |
| External conference focus / MRF | Conference control, media allocation, mixing, transcoding and participant media paths. Control and processing may be separate functions. |
| [[BB-009-voice-gateway]] | Bidirectional agent audio, existing speech/turn/interrupt/heard-state pipeline, native RTP adapter alongside the LiveKit adapter. |
| [[BB-002-data-plane]] | Authenticated conversation, principal/agent access, authoritative goals, capabilities, approvals, effect ledger and durable work. |

Logical boundaries, not a mandated microservice/package layout. The AI AS does not need to forward every RTP packet; human media stays on the operator's negotiated media path. No replacement MMTel TAS or general-purpose MRF.

The IMS core, SIP signaling engine, conference/MRF provider and audio transport have separate replacement tests. Prefer the existing protocol boundary when it already isolates a provider. Expose a Go interface where participation or voice needs an app-owned operation contract, such as resource inventory or audio playout.

## How the requirements are realized

### 1. Network service control — [[FR-116-integrate-the-ai-service-into-an-ims-network]], [[CON-007-native-ims-does-not-require-a-vendor-ai-platform]]

Keep Kamailio as a reference IMS and optional edge proxy. The AS uses standardized ISC/SIP with qualified cores. The operator owns iFC, service ordering and routing. Keep core-specific diagnostics and lab provisioning outside the AS. Preserve the service-chain continuation context at the protocol boundary, and keep subscriber trust, optional Diameter Sh and deployment-specific routing within the integration profile or its narrowly scoped adapters. A commercial S-CSCF can connect directly once its profile is qualified.

Use ISC/SIP (3GPP TS 23.228, 24.229) with operator-provisioned iFC, originating and terminating profiles and explicit service-chain return. A normal call must work without starting a speech or agent session. For each direction, verify eligibility, downstream service-chain return and the configured S-CSCF behavior when the optional AS is unavailable at initial invocation. Keep established signaling ownership during drain. Capture exclusion of emergency/bypass traffic in the lab profile. iFC invokes a service at setup; it does not grant arbitrary access to established calls.

In the first topology, the two people are connected through an external mixer or conference focus (the server that joins the audio of a call). The operator runs it and it owns its media resources. Robotelos only asks it to add or remove the assistant's leg ([ADR 0048](https://github.com/robotelos/robotelos/blob/main/docs/adr/0048-ims-assistant-participation-and-call-control.md)). If an operator's call audio does not run through such a mixer, or the operator does not let Robotelos use it, a separate decision is needed on a signaling B2BUA participating from call setup, owning separate SIP dialogs and able to renegotiate media on activation. A record-routing proxy alone does not have that authority; a SIP trunk alone supplies only an AI leg. Record the operator's media setup (initial direct media or pre-anchored human media), compatibility and failover envelope in the operator profile of ADR 0048 before claiming support.

Define a versioned operator integration profile (AS URI and trust/transport, subscriber eligibility, originating/terminating iFC triggers and order, default handling and timeout, service exclusions, supported SIP extensions, dialog authority, media resource routes and control capabilities, disable/drain routing). Prefer a provisioned subscriber-to-principal binding for the first profile. An optional subscriber-data adapter may query an operator API or Diameter Sh (TS 29.328/329) only when needed; never duplicate HSS or SIM credentials. Test hold/resume, call waiting, diversion, transfer and identity/privacy handling as coexistence scenarios for the chosen profile. Unsupported supplementary interactions are explicit exclusions, not silently treated as supported. Preserve required charging correlation metadata under the operator profile; ordinary telecom charging stays with the operator; AI usage metering is a separate concern.

### 2. Participation and media — [[FR-112-invite-a-personal-agent-into-an-ongoing-call]], [[FR-114-join-and-leave-with-native-telephony-media]], [[CON-008-native-telephony-does-not-require-webrtc]]

On authorized activation, resolve the established call, allocate or reuse conference resources, negotiate the AI leg, verify the required announcement, attach the assistant and enable AI audio under the approved participation and audience policy. Declare active after authorization, conference attachment and local media readiness. Use independently decoded markers as lab evidence of end-to-end media in both directions. Dismissal, revocation or hang-up stops AI audio and detaches the AI leg; compensate partial joins and preserve or restore the human topology where supported.

Robotelos gives each human call its own stable ID. SIP Call-IDs, tags and dialog IDs stay inside the SIP adapter. Model the logical telephony session independently of SIP transactions and dialogs. A Call Leg Manager (a logical Go module, not a mandatory extra service) owns leg identities, dialog correlation, forked/early/confirmed branches, linked requests, offer/answer coordination and termination. The telephony session controller consumes typed events (established, hold/resume, participant change, termination) independently from the assistant's requested/authorized/joining/active/leaving/ended/failed lifecycle. The table "State names" in [ADR 0048](https://github.com/robotelos/robotelos/blob/main/docs/adr/0048-ims-assistant-participation-and-call-control.md) connects these names to the names in the code. A hold or transfer is not automatically an agent goal transition; re-evaluate membership/consent and suspend AI media if authority becomes uncertain. Use per-session serialization or equivalent concurrency control, not an LLM or general workflow engine for SIP.

For converting an existing point-to-point call, qualify two candidate procedures against the profile:
- Conference focus/factory with REFER (RFC 3515) and INVITE/Replaces (RFC 3891, RFC 4579 section 5.10); check endpoint capability and REFER outcome, correlate replacement legs, avoid tearing down an old path prematurely, and compensate unsuccessful replacements.
- Re-INVITE with SDP offer/answer (RFC 3261/3264) on dialogs the AS actually controls; coordinate both sides, ACK, glare/491, partial acceptance and rollback. UPDATE and session timers are only used as supported by the selected profile (RFC 3311/4028).

Both can preserve the logical human call even when dialog IDs change. The first pre-anchored conference lab remains a simpler feature proof; it does not demonstrate conversion of a direct-media call. Require traces and decoded audio for the selected conversion topology before advertising support.

Keep conference/media control separate from audio transport. Evaluate SIP conference focus (TS 24.147, RFC 4579), MSML (RFC 5707) as an early external-MRF interoperability spike where exposed (SIP control dialog and INFO payloads, conference creation, connection join/unjoin and destruction, correlated responses/events), and Cr/MEDIACTRL (RFC 6230/6505) where supported. MSML is an informational RFC, not a universally mandatory IMS interface. Separate protocol encoding from provider-specific capability/mapping profiles; validate actual resource semantics, errors and reconciliation. Do not implement the MRFC–MRFP internal control protocol unless a separate requirement justifies it. Provider adapters expose supported conference operations and capabilities (mix-minus, per-party streams, private injection, codec/security); unsupported required capabilities fail explicitly. No proprietary provider is mandatory.

Reuse existing [voice.Transport](https://github.com/robotelos/robotelos/blob/main/voice/voice.go), STT/TTS and [voice.Session](https://github.com/robotelos/robotelos/blob/main/voice/session.go). Add native RTP/SRTP transport with 16 kHz inbound PCM and 24 kHz outbound PCM at the existing boundary. Retain the [LiveKit adapter](https://github.com/robotelos/robotelos/blob/main/voice/livekit/transport.go). Refactor only room-specific admission/provisioning in [voice/gateway](https://github.com/robotelos/robotelos/blob/main/voice/gateway/gateway.go) and composition; do not create fake LiveKit rooms or duplicate the voice pipeline. Captions/data lanes are optional capabilities; audio-only sessions can work without them. Mixed input lacks trusted speaker identity by default.

Use upstream sipgo as the SIP library for the first topology ([ADR 0051](https://github.com/robotelos/robotelos/blob/main/docs/adr/0051-sipgo-as-the-sip-library.md)). Diago/Diagox are references only, because their MPL-2.0 license is not on the robotelos list of allowed licenses. Study LiveKit SIP rather than importing a mandatory SFU/Redis service. Reuse existing LiveKit media-sdk and Pion RTP/RTCP/SDP/SRTP as appropriate after license and API validation. Start with G.711 PCMU over isolated UDP/RTP for the lab. Asterisk ARI External Media uses configured codec/endpoints. The SIP profile separately covers SDP offer/answer and a declared RTP/SRTP security policy. Reject unsupported required media properties. See [#449](https://github.com/robotelos/robotelos/issues/449) for library references and evaluation tasks.

Public Java reference implementations are research and optional interoperability fixtures, not runtime dependencies: NIST JAIN SIP for transaction/dialog semantics, CORSAC SIP for a more recent stack reference, Restcomm SIP Servlets for B2BUA linked-leg/session handling, JAIN SIP HA for state replication, JAIN SLEE SIP for typed protocol events, and JSR 309 for abstract media control. The epic lists exact Maven coordinates, source repositories, inspection questions and license constraints. Derive independently implemented Go behavior from standards and black-box traces; do not port AGPL/GPL or proprietary source into Apache-2.0 Robotelos. Keep Java out of the product dependency graph.

### 3. Identity, authorization and durable work — [[FR-113-authorize-and-bind-a-personal-agent]], [[FR-115-continue-authorized-work-after-the-call]], [[QR-032-call-audio-and-private-agent-data-remain-authorized]]

Resolve a trusted subscriber-to-principal binding and authenticate activation for the particular call and agent. Enforce consent before media crosses into AI processing; separate participation permission, audience permission and capability/effect authorization. Use a call-bound activation grant and carry mixed input as untrusted at the conversation boundary. The first lab uses a shared session with allowlisted public output, isolated from private owner context and privileged capabilities. An authenticated owner confirms the exact private action via the companion client under existing approval rules. Enforce audience routing before captioning or synthesis. Fence media at revocation and expire the media authorization lease when renewal is lost.

Keep telephony session, SIP dialogs, media sessions, assistant participation, conversation and durable goal/execution distinct. The gateway is a RoboCoP client, not the engine. A call ending releases media and the subscription; it does not by itself cancel authorized accepted work. Conversely, it cannot extend a call-scoped grant. Reuse the engine's existing operation ledger and reconciliation rules, and authenticated conversation resume for another channel.

### 4. Reliability, latency and operation — [[QR-030-ai-failure-does-not-end-the-human-call]], [[QR-031-ims-integration-adds-bounded-latency]], [[QR-034-telephony-remains-available-under-ai-overload-and-drain]]

Implement a deterministic participation state machine and stable activation IDs. Use explicit ownership/affinity, SIP transaction/offer-answer handling, bounded timers and cleanup; compensate partial media changes and reconcile unknown provider outcomes instead of blindly allocating again. Keep the model out of signaling, decouple AI workers and speech providers from the ordinary call path, and bound real-time queues and per-tenant admission. New AI work can be refused under saturation without deliberately dropping calls. Drain by refusing new admission while preserving supported existing sessions. Record health, latency, active legs and cleanup metrics without call audio/private payloads. Durability of business events is not SIP dialog or RTP recovery.

Separate three recovery mechanisms: (1) session ownership and routing affinity, (2) protocol-state reconstruction and (3) delivery of subsequent SIP requests to the surviving owner. An ownership record with session ID, owner, epoch/version and lease can use existing PostgreSQL coordination if justified; fence stale owners and serialize per-session operations. Keep critical dialog handling local/fast rather than persisting every SIP event or RTP packet. Study whether the Go stack can reconstruct local/remote tags, CSeq, route sets, remote target, confirmed SDP, session-refresh timers, correlated legs and external conference IDs; document transaction/early-dialog limits separately. A database lease alone is not transparent SIP failover. First ship explicit affinity and a documented failure envelope; recovery of confirmed dialogs and in-flight transactions is a later separately tested capability. Do not relocate healthy sessions on node return just to rebalance.

Reserve capacity for in-dialog ACK/BYE/CANCEL, refresh, re-INVITE responses, timeout and cleanup handling; AI admission must not exhaust signaling workers/queues. Separate new call/assistant admission and active-session lifecycle budgets, limit provider operations, and gradually reopen admission after restart if needed. Do not retire a draining instance with established signaling ownership until it finishes or a tested handover completes.

AI-only faults must not terminate the human call; shared IMS/MRF/in-path AS failures require a separate documented and tested recovery envelope. Measure logical call continuity and decoded human audio in both directions as well as SIP state. A deliberate, authorized and successfully correlated dialog replacement within the selected profile is not a call drop; distinguish ordinary setup overhead, activation-to-media readiness and actual audible answer latency. The linked quality scenarios give proposed thresholds, test conditions and evidence.

### 5. Incremental proof — [[QR-033-the-same-ai-as-interoperates-with-two-ims-cores]]

| Slice | Evidence |
|---|---|
| Native transport and deterministic tests | SIPp/synthetic PCM fixtures, existing voice test harness, speech mocks and no mandatory LiveKit server. |
| Conference feature | Asterisk ARI bridges and externalMedia in containers: establish A–B before join, prove speech both ways, remove AI and preserve human audio. This is SIP/media proof only. |
| IMS service integration | Kamailio IMS with provisioned HSS/iFC and real service-chain invocation/return, both call directions, bypass and selected mid-call conversion with correlated leg traces. Qualify OpenSIPS IMS CE or another independent IMS with originating and terminating iFC/ISC traces. Repeat the common profile with identical AS/voice artifacts after qualification. |
| Operational and negative cases | Fault injection including failed replacement/re-INVITE and ownership conflicts, authorization and audience tests, RTP timing, active signaling under AI saturation, load, draining and cleanup; compare baseline and report unsupported scenarios. |
| Optional carrier/mobile validation | Open5GS with appropriate RAN/UE setup, independent external media provider, then authorized carrier lab. Distinguish MRF portability from IMS core portability and handset/VoLTE/VoNR compliance. |

Keep wake-word, IMS Data Channel/DCSF, multi-assistant conferences and full carrier certification out of the first slice. Existing LiveKit channels must continue to work. Follow license gates, deployment conventions and canonical Robotelos ADRs.

> [!assumption]
> It is not proven that an operator has such a mixer and lets Robotelos use it. In the lab, the calls go through the mixer from the start. The operator profile and its evidence stay open in [ADR 0048](https://github.com/robotelos/robotelos/blob/main/docs/adr/0048-ims-assistant-participation-and-call-control.md). Advance a signaling B2BUA only after a separate decision, with evidence for service-chain return, rollback and dialog ownership. A native SIP lab can ship as lab evidence while the ISC or second-core gate remains open.

Implementation: [epic #449](https://github.com/robotelos/robotelos/issues/449), [provider-independence review](https://github.com/robotelos/robotelos/blob/e4ed1358fe6da347cbb4b1e37f76d33fd60448da/docs/architecture/ims-provider-independence-review.md).
