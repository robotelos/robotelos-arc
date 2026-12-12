---
id: QR-032
type: quality-requirement
title: "Call audio and private agent data remain authorized"
status: draft
created: 2026-12-12
updated: 2026-12-12
sources: ["[[raw/sources/SRC-010-vendor-neutral-ims-assistant-issue-449]]"]
related: []
tags: [quality-requirement]
dimensions: [secure]
priority: should
testable: true
---

# Call audio and private agent data remain authorized

**Q42 dimensions.** secure.

**Scenario (Q42 quality scenario).** > follows [[Q42]]

- **Source.** Untrusted SIP peer or unauthorized participant.
- **Stimulus.** Spoof identity, cross-account activation, revoke permission, or request private data in a shared call.
- **Environment.** Multi-account lab including concurrent calls and deterministic mocks.
- **Response.** Verify trusted identity, enforce grants, stop media on revocation and route private output only to authorized audiences.
- **Measure.** Zero successful unauthorized activations or audio frames released before authorization; zero cross-tenant disclosures and no sensitive audio in default logs across negative test scenarios.

**Applies to.** [[FR-113-authorize-and-bind-a-personal-agent]], [[FR-115-continue-authorized-work-after-the-call]].

Proposed verification targets, not a carrier SLA. See [#449](https://github.com/robotelos/robotelos/issues/449).
