---
id: QR-030
type: quality-requirement
title: "AI failure does not end the human call"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-010-vendor-neutral-ims-assistant-issue-449]]"]
related: []
tags: [quality-requirement]
dimensions: [reliable]
priority: should
testable: true
---

# AI failure does not end the human call

**Q42 dimensions.** reliable.

**Scenario (Q42 quality scenario).** > follows [[Q42]]

- **Source.** Network, MRF or AI worker.
- **Stimulus.** AI leg fails, times out or is dismissed during a call.
- **Environment.** Supported, explicitly declared call topology in a lab; separately inject signaling owner crash.
- **Response.** Isolate failed AI resources, retain or restore human media, and record outcomes.
- **Measure.** In all declared fail-open scenarios, zero human call releases caused by an AI worker failure or agent removal; zero orphan agent legs after the configured cleanup deadline. Record audio disruption and any topology where AS crash cannot be recovered.

**Applies to.** [[FR-112-invite-a-personal-agent-into-an-ongoing-call]], [[FR-114-join-and-leave-with-native-telephony-media]].

Proposed verification targets, not a carrier SLA. See [#449](https://github.com/robotelos/robotelos/issues/449).
