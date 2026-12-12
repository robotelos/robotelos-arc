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
drivers: ["[[FR-112-invite-a-personal-agent-into-an-ongoing-call]]","[[FR-113-authorize-and-bind-a-personal-agent]]","[[FR-114-join-and-leave-with-native-telephony-media]]","[[FR-115-continue-authorized-work-after-the-call]]","[[QR-030-ai-failure-does-not-end-the-human-call]]","[[QR-031-ims-integration-adds-bounded-latency]]","[[QR-032-call-audio-and-private-agent-data-remain-authorized]]","[[QR-033-the-same-ai-as-interoperates-with-two-ims-cores]]","[[CON-007-native-ims-does-not-require-a-vendor-ai-platform]]","[[CON-008-native-telephony-does-not-require-webrtc]]","[[QR-001-accepted-work-survives-restarts-and-lost-clients]]","[[QR-004-the-model-cannot-grant-authority]]","[[CON-005-adapters-never-redefine-domain-state]]"]
decisions: []
state: target
superseded-by:
---

# Standards-based IMS assistant with external media

> follows [[arc42]] (section 4)

**In short.** Add an optional Go AI IMS Application Server and a native RTP media adapter to the existing [[BB-009-voice-gateway]], retaining the [[BB-002-data-plane]] as authority for agent work. The operator's IMS and external media resources remain responsible for telecommunications and mixing. This is a proposed target, not a mirrored accepted ADR.

## Strategy

- [[CON-007-native-ims-does-not-require-a-vendor-ai-platform]] → ISC/SIP (3GPP TS 23.228, 24.229) with operator-provisioned iFC, originating and terminating profiles. iFC alone does not grant mid-call control. Compare signaling-only B2BUA from initial call setup with existing conference-focus control; a proxy alone cannot arbitrarily change dialogs. Preserve MMTel chain, emergency bypass and rollback. Adopt only after trace-based PoC.
- [[CON-008-native-telephony-does-not-require-webrtc]] → separate conference/media control from native RTP/SRTP media transport. External focus/MRF provides mixing and transcoding. Standard SIP conference profile (TS 24.147, RFC 4579), evaluate Cr/MEDIACTRL (RFC 6230 and 6505) where exposed by the operator and optional MSML (RFC 5707), operator-specific adapters only when needed. Use existing LiveKit media-sdk and Pion RTP/RTCP/SDP/SRTP; evaluate upstream sipgo, Diago and Diagox. LiveKit SIP is reference code, not a required SFU/Redis service. G.711 baseline; AMR-WB/EVS handled by carrier transcoding if supported.
- [[QR-030-ai-failure-does-not-end-the-human-call]] and [[QR-031-ims-integration-adds-bounded-latency]] → deterministic call/participation lifecycle, session affinity, bounded queues and negotiated SDP; no LLM on critical signaling path. Distinguish SIP/media ownership from durable execution, journal participation transitions, compensate partial joins and reconcile UNKNOWN outcomes; do not claim transparent SIP failover from DB persistence.
- [[QR-032-call-audio-and-private-agent-data-remain-authorized]] → authenticate activation and trusted network identity, scope principal/agent/participant grants, enforce consent and private-output audience, reject duplicates. No ambient wake-word audio in MVP; explicit API activation. Separate telephony session, call leg, media session, participation, conversation and goal lifetimes. Resume authorized work via RoboCoP; hang-up stops audio, not necessarily goals.
- [[QR-033-the-same-ai-as-interoperates-with-two-ims-cores]] → tiered verification: SIPp and synthetic media fixtures + deterministic model mocks; Asterisk ARI bridge/externalMedia in containers; Kamailio IMS with iFC and HSS; repeat with OpenSIPS IMS CE; optional authorized Open5GS + RAN/UE VoLTE/VoNR lab. Test failure and privacy scenarios, retain sanitized traces, distinguish SIP-only, IMS and real UE evidence.
- Verify quality by topology, not a single happy-path demo: AI-only fault isolation vs shared IMS/MRF/AS failures; ordinary call setup vs activation-to-bidirectional-media vs audible reply latency; authorization at the actual media and effect boundaries; common-profile pass/fail on two IMS cores with separately stated media-server evidence. See the linked quality scenarios for measurement definitions and proposed budgets.
- Keep Data Channel/DCSF, wake-word activation, full MMTel replacement and carrier-grade certification out of first slice. Keep existing LiveKit channels unchanged. Follow repository license gates and existing deployment conventions.

> [!assumption]
> Choice of B2BUA vs external focus, exact media control profile, activation authority, latency budget and call failover envelope require an upstream ADR and operator validation. No decision record is created here because the authoritative ADR does not yet exist.

Implementation: [epic #449](https://github.com/robotelos/robotelos/issues/449).
