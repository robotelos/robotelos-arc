---
id: QR-033
type: quality-requirement
title: "The same AI AS interoperates with two IMS cores"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-010-vendor-neutral-ims-assistant-issue-449]]"]
related: []
tags: [quality-requirement]
dimensions: [flexible, suitable]
priority: should
testable: true
---

# The same AI AS interoperates with two IMS cores

**Why this matters.** Vendor independence means a network operator can deploy Robotelos without buying a specific TAS/AI platform or replacing its existing IMS core and MRF. It does not mean all optional features of every IMS implementation are supported.

**Q42 dimensions.** Flexible, suitable.

## Scenario — move to a second independent IMS

- **Source.** Network integrator.
- **Stimulus.** Deploy the same version of the Robotelos AI AS and voice gateway against another independently implemented IMS.
- **Environment.** Pinned Kamailio IMS and OpenSIPS IMS CE labs, with provisioned subscriber/iFC routing, a declared common signaling/media profile and equivalent test endpoints. Asterisk or another external media server may supply lab conferencing; state exactly which interface was used.
- **Response.** Configure network addresses, trust, service profile and provider adapters without editing the shared AI AS, voice session or agent engine; run the same black-box scenarios.
- **Measure.** Same AS and voice-gateway artifact versions/digests pass 100% of the mandatory common-profile scenarios on both IMS implementations: originating and terminating ISC invocation and correct return to the service chain; A–B call established before AI activation; authorized agent join and bidirectional media; removal and continued A–B audio; hang-up cleanup; unauthorized activation rejected; AI-side failure isolation. Native profile starts with no LiveKit server, no WebRTC and no named commercial TAS/AI service. Capture SIP traces, media assertions, exact configuration differences and adapter-specific changes. Any unsupported mandatory scenario is a failed or blocked portability gate, not a pass by documentation.

**Evidence boundaries.** Generic SIP/Asterisk-only tests prove media/feature behavior, not ISC/iFC interoperability. IMS core tests prove only the stated lab profile; they do not prove handset VoLTE/VoNR, IMS AKA, charging, roaming, emergency or carrier MRF interoperability unless separately exercised. A second independently implemented media-control provider is useful to demonstrate MRF portability; do not claim that property from two IMS cores sharing the same Asterisk adapter. Record standards release and optional deviations in the compatibility matrix.

**Applies to.** [[FR-112-invite-a-personal-agent-into-an-ongoing-call]], [[FR-114-join-and-leave-with-native-telephony-media]], [[CON-007-native-ims-does-not-require-a-vendor-ai-platform]], [[CON-008-native-telephony-does-not-require-webrtc]].

This is a proposed measurable minimum portability gate, not a claim that either lab is already passing.

Source and implementation: [Robotelos epic #449](https://github.com/robotelos/robotelos/issues/449).
