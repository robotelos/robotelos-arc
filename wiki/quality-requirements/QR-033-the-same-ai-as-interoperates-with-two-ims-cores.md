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

**Q42 dimensions.** Flexible, suitable.

**Scenario (Q42 quality scenario).** > follows [[Q42]]

- **Source.** Operator/integrator.
- **Stimulus.** Deploy the same AS to a second IMS implementation.
- **Environment.** Version-pinned Kamailio IMS and OpenSIPS IMS CE labs, documented common supported profile.
- **Response.** Use configuration/adapters at boundaries; exercise originating and terminating ISC triggers, join/remove and failure handling.
- **Measure.** Same AS binary passes shared scenarios on both profiles; deviations documented with trace evidence. SIP-only and actual mobile UE tests reported separately.

**Applies to.** [[FR-112-invite-a-personal-agent-into-an-ongoing-call]], [[FR-114-join-and-leave-with-native-telephony-media]].

Proposed verification targets, not a carrier SLA. See [#449](https://github.com/robotelos/robotelos/issues/449).
