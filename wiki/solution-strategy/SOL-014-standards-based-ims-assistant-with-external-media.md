---
id: SOL-014
type: solution-strategy
title: "Standards-based IMS assistant with external media"
status: draft
created: 2026-12-12
updated: 2026-12-12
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

**In short.** Add an optional Go AI IMS Application Server and a native RTP media adapter to the existing [[BB-009-voice-gateway]], retaining the [[BB-002-data-plane]] as authority for agent work. The operator's IMS and external media resources remain responsible for telecommunications and mixing. This is a proposed target, not a mirrored accepted ADR.

## Responsibility and integration boundary

| Part | Responsibility |
|---|---|
| Operator IMS / S-CSCF and existing MMTel services | Subscriber registration, network trust, iFC service ordering and ordinary call routing. The operator owns the telephony service. |
| Robotelos AI IMS Application Server (proposed) | Deterministic SIP/ISC service invocation, call/dialog correlation, participation admission and conference control; no model on the signaling path. |
| External conference focus / MRF | Conference control, media allocation, mixing, transcoding and participant media paths. Control and processing may be separate functions. |
| [[BB-009-voice-gateway]] | Bidirectional agent audio, existing speech/turn/interrupt/heard-state pipeline, native RTP adapter alongside the LiveKit adapter. |
| [[BB-002-data-plane]] | Authenticated conversation, principal/agent access, authoritative goals, capabilities, approvals, effect ledger and durable work. |

Logical boundaries, not a mandated microservice/package layout. The AI AS does not need to forward every RTP packet; human media stays on the operator's negotiated media path. No replacement MMTel TAS or general-purpose MRF.

## How the requirements are realized

### 1. Network service control — [[FR-116-integrate-the-ai-service-into-an-ims-network]], [[CON-007-native-ims-does-not-require-a-vendor-ai-platform]]

Use ISC/SIP (3GPP TS 23.228, 24.229) with operator-provisioned iFC, originating and terminating profiles and explicit service-chain return. A normal call must work without starting a speech or agent session. For each direction, verify eligibility, downstream service-chain return and the configured S-CSCF behavior when the optional AS is unavailable at initial invocation. Keep established signaling ownership during drain. Capture exclusion of emergency/bypass traffic in the lab profile. iFC invokes a service at setup; it does not grant arbitrary access to established calls.

Prefer external conference-focus control if a supported standard interface already supplies the required control. Otherwise evaluate a signaling B2BUA participating from call setup, owning separate SIP dialogs and able to renegotiate media on activation. A record-routing proxy alone does not have that authority; a SIP trunk alone supplies only an AI leg. Document the selected topology (initial direct media vs pre-anchored human media), compatibility and failover envelope in an upstream ADR before claiming support.

### 2. Participation and media — [[FR-112-invite-a-personal-agent-into-an-ongoing-call]], [[FR-114-join-and-leave-with-native-telephony-media]], [[CON-008-native-telephony-does-not-require-webrtc]]

On authorized activation, resolve the established call, allocate or reuse conference resources, negotiate the AI leg, attach it, announce participation and enable AI audio only when permitted. Declare active after authorization, conference attachment and local media readiness. Use independently decoded markers as lab evidence of end-to-end media in both directions. Dismissal, revocation or hang-up stops AI audio and detaches the AI leg; compensate partial joins and preserve or restore the human topology where supported.

Keep conference/media control separate from audio transport. Evaluate SIP conference focus (TS 24.147, RFC 4579), Cr/MEDIACTRL (RFC 6230/6505) where exposed, and optional MSML (RFC 5707). Provider adapters expose supported conference operations and capabilities (mix-minus, per-party streams, private injection, codec/security); unsupported required capabilities fail explicitly. No proprietary provider is mandatory.

Reuse existing [voice.Transport](https://github.com/robotelos/robotelos/blob/main/voice/voice.go), STT/TTS and [voice.Session](https://github.com/robotelos/robotelos/blob/main/voice/session.go). Add native RTP/SRTP transport with 16 kHz inbound PCM and 24 kHz outbound PCM at the existing boundary. Retain the [LiveKit adapter](https://github.com/robotelos/robotelos/blob/main/voice/livekit/transport.go). Refactor only room-specific admission/provisioning in [voice/gateway](https://github.com/robotelos/robotelos/blob/main/voice/gateway/gateway.go) and composition; do not create fake LiveKit rooms or duplicate the voice pipeline. Captions/data lanes are optional capabilities; audio-only sessions can work without them. Mixed input lacks trusted speaker identity by default.

Use upstream sipgo as the signaling candidate, compare Diago/Diagox for dialog/media functionality; study LiveKit SIP rather than importing a mandatory SFU/Redis service. Reuse existing LiveKit media-sdk and Pion RTP/RTCP/SDP/SRTP as appropriate after license and API validation. Start with G.711 PCMU over isolated UDP/RTP for the lab. Asterisk ARI External Media uses configured codec/endpoints. The SIP profile separately covers SDP offer/answer and a declared RTP/SRTP security policy. Reject unsupported required media properties. See [#449](https://github.com/robotelos/robotelos/issues/449) for library references and evaluation tasks.

### 3. Identity, authorization and durable work — [[FR-113-authorize-and-bind-a-personal-agent]], [[FR-115-continue-authorized-work-after-the-call]], [[QR-032-call-audio-and-private-agent-data-remain-authorized]]

Resolve a trusted subscriber-to-principal binding and authenticate activation for the particular call and agent. Enforce consent before media crosses into AI processing; separate participation permission, audience permission and capability/effect authorization. Use a call-bound activation grant and carry mixed input as untrusted at the conversation boundary. The first lab uses a shared session with allowlisted public output, isolated from private owner context and privileged capabilities. An authenticated owner confirms the exact private action via the companion client under existing approval rules. Enforce audience routing before captioning or synthesis. Fence media at revocation and expire the media authorization lease when renewal is lost.

Keep telephony session, SIP dialogs, media sessions, assistant participation, conversation and durable goal/execution distinct. The gateway is a RoboCoP client, not the engine. A call ending releases media and the subscription; it does not by itself cancel authorized accepted work. Conversely, it cannot extend a call-scoped grant. Reuse the engine's existing operation ledger and reconciliation rules, and authenticated conversation resume for another channel.

### 4. Reliability, latency and operation — [[QR-030-ai-failure-does-not-end-the-human-call]], [[QR-031-ims-integration-adds-bounded-latency]], [[QR-034-telephony-remains-available-under-ai-overload-and-drain]]

Implement a deterministic participation state machine and stable activation IDs. Use explicit ownership/affinity, SIP transaction/offer-answer handling, bounded timers and cleanup; compensate partial media changes and reconcile unknown provider outcomes instead of blindly allocating again. Keep the model out of signaling, decouple AI workers and speech providers from the ordinary call path, and bound real-time queues and per-tenant admission. New AI work can be refused under saturation without deliberately dropping calls. Drain by refusing new admission while preserving supported existing sessions. Record health, latency, active legs and cleanup metrics without call audio/private payloads. Durability of business events is not SIP dialog or RTP recovery.

AI-only faults must not terminate the human call; shared IMS/MRF/in-path AS failures require a separate documented and tested recovery envelope. Measure human audio continuity as well as SIP state; distinguish ordinary setup overhead, activation-to-media readiness and actual audible answer latency. The linked quality scenarios give proposed thresholds, test conditions and evidence.

### 5. Incremental proof — [[QR-033-the-same-ai-as-interoperates-with-two-ims-cores]]

| Slice | Evidence |
|---|---|
| Native transport and deterministic tests | SIPp/synthetic PCM fixtures, existing voice test harness, speech mocks and no mandatory LiveKit server. |
| Conference feature | Asterisk ARI bridges and externalMedia in containers: establish A–B before join, prove speech both ways, remove AI and preserve human audio. This is SIP/media proof only. |
| IMS service integration | Kamailio IMS with provisioned HSS/iFC and real service-chain invocation/return, both call directions and bypass. Qualify OpenSIPS IMS CE or another independent IMS with originating and terminating iFC/ISC traces. Repeat the common profile with identical AS/voice artifacts after qualification. |
| Operational and negative cases | Fault injection, authorization and audience tests, RTP timing, load, draining and cleanup; compare baseline and report unsupported scenarios. |
| Optional carrier/mobile validation | Open5GS with appropriate RAN/UE setup, independent external media provider, then authorized carrier lab. Distinguish MRF portability from IMS core portability and handset/VoLTE/VoNR compliance. |

Keep wake-word, IMS Data Channel/DCSF, multi-assistant conferences and full carrier certification out of the first slice. Existing LiveKit channels must continue to work. Follow license gates, deployment conventions and canonical Robotelos ADRs.

> [!assumption]
> Use a pre-anchored external mixer for the first native-media lab and qualify external focus control first for IMS. The upstream ADR owns the supported topology, mandatory signaling and media profile, activation authority and recovery envelope. Advance a signaling B2BUA only with evidence for service-chain return, rollback and dialog ownership. A native SIP lab can ship as lab evidence while the ISC or second-core gate remains open.

Implementation: [epic #449](https://github.com/robotelos/robotelos/issues/449).
