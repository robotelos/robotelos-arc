---
id: QR-031
type: quality-requirement
title: "IMS integration adds bounded latency"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-010-vendor-neutral-ims-assistant-issue-449]]"]
related: []
tags: [quality-requirement]
dimensions: [efficient, usable]
priority: should
testable: true
---

# IMS integration adds bounded latency

**Q42 dimensions.** efficient, usable.

**Scenario (Q42 quality scenario).** > follows [[Q42]]

- **Source.** Subscriber and network.
- **Stimulus.** Call establishment and authorized mid-call activation.
- **Environment.** Pinned unloaded local IMS lab with baseline, sample count and load recorded.
- **Response.** Keep LLM and model startup off SIP signaling; establish agent media promptly.
- **Measure.** Proposed p95 incremental call setup overhead <= 50 ms; p95 activation to media-ready <= 1 s excluding consent and model warmup. Report p50/p95/p99, RTP jitter/loss, and existing [[QR-010-voice-turns-answer-quickly]] results. Confirm budgets with owner/operator.

**Applies to.** [[FR-112-invite-a-personal-agent-into-an-ongoing-call]], [[FR-114-join-and-leave-with-native-telephony-media]].

Proposed verification targets, not a carrier SLA. See [#449](https://github.com/robotelos/robotelos/issues/449).
