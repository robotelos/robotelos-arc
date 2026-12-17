---
id: SOL-016
type: solution-strategy
title: "Persistent agent-centric interaction and proactive communication"
status: draft
created: 2026-12-16
updated: 2026-12-16
sources: ["[[raw/sources/SRC-014-persistent-personal-assistant-experience]]","[[raw/sources/SRC-015-principal-aware-shared-agent-definitions]]"]
related: ["[[SOL-010-conversations-as-a-durable-journal-with-live-delivery]]","[[SOL-012-the-goal-manager-reconciles-supervises-and-verifies-goals-in]]","[[SOL-013-workload-specific-isolation-and-trusted-capability-enforcement]]","[[SOL-015-dependency-aware-agent-progressive-delivery]]"]
tags: [solution-strategy]
drivers: ["[[GOAL-021-continuous-and-proactive-personal-assistant-experience]]","[[GOAL-018-persistent-agent-identity-memory-and-context]]","[[GOAL-010-agents-proactively-fulfill-ongoing-responsibilities]]","[[GOAL-014-autonomy-remains-under-human-and-organizational-control]]","[[QR-041-responsive-conversations-during-background-work]]","[[QR-042-reliable-offline-updates-and-activity-attribution]]","[[QR-043-long-lived-assistants-remain-efficient-and-portable]]","[[QR-044-personal-context-and-notifications-respect-user-control]]","[[QR-045-assistant-upgrades-preserve-accepted-work]]"]
decisions: []
state: target
superseded-by:
---

# Persistent agent-centric interaction and proactive communication

> follows [[arc42]] (section 4). Proposed target; no new accepted ADR. Tracker: [#592](https://github.com/robotelos/robotelos/issues/592).

## In short

A personal assistant is a stable authorized logical address, not a forever-running process or model session. It presents one default ongoing conversation and activity views while independently executing finite goals. Session, group and task/A2A modes remain valid. Reuse RoboCoP, engine-owned progression, operation ledger, goal manager and existing authorization.

## Current evidence and gaps

At robotelos commit [7ef8fe2](https://github.com/robotelos/robotelos/tree/7ef8fe2ae10d8e04b7e49bd530ec011f0971a61a), `engine/submit.go` permits five open goals per conversation and `workitems.go` resolves individual work. `goalagent/reporter.go` durably posts results by event identity; `progress.go` is deliberately ephemeral and closes by conversation. Playground `threads.ts` stores discovery in browser local storage. Goals and runs currently require conversation IDs. Scheduling is proposed in `docs/architecture/queues-and-schedulers.md`; `accounts-and-memory.md` documents memory concepts, not verified lifecycle. These are inspection findings, not runtime test results.

## Responsibilities and realization

| Concern | Target design and reuse | Requirements / issue |
|---|---|---|
| Identity and interaction address | Reuse existing personal-agent owner and directory contracts if sufficient. Resolve a stable principal/account/agent/environment binding and primary logical conversation atomically at the authorized data plane. Internal segmentation/rollover is allowed; client IDs are not authoritative. No new per-user process. | [[FR-127-discover-and-resume-the-primary-assistant-conversation]], #593 |
| Release continuity | Compare existing conversation lineage/rollover with per-new-run effective selection. Keep the stable logical address distinct from physical journal and effective revision; accepted runs keep immutable pins and current authority. Align ADR 0023/0018 and #450 before changing selection; no forced migration or silent repinning. | [[FR-134-upgrade-an-assistant-without-losing-identity-or-work]], #593 |
| Listener and activities | Listener takes bounded recent context, relevant memory, open obligations and activity references. Engine owns progress and controls; user-facing activity projection reuses Explorer/timeline, not a second run store. Scope progress close and attribution by run; preserve concurrent admission limits. | [[FR-128-manage-independent-activities-while-conversing]], #594 |
| Durable messages and delivery | Narrator/reporter derive messages from facts with stable cause and event identity; commit important results and decisions to journal. Keep transient live frames ephemeral. Read state and notification intents are authorized projections/outbox, with idempotent retries, expiry and provider uncertainty. Recheck destination permissions; avoid sensitive push payloads. | [[FR-129-receive-durable-agent-initiated-messages]], [[FR-130-receive-and-manage-authorized-offline-notifications]], #595 |
| Concerns and scheduling | Reuse #294 decision gate and [[FR-103-decide-how-goals-react-to-the-world-without-a-message]]–106; authenticated observation and durable occurrence matching, finite goal activation, read-only by default and scoped grants for writes. Decide horizon/reopening, DST/missed occurrences and budgets; no continuous model loop. No runtime implementation before accepted S34 ADR and prerequisites. | [[FR-131-manage-ongoing-responsibilities-and-scheduled-work]], #597 |
| Memory | Separate durable work from relevant learned context. Reuse fact scopes where appropriate; define provenance, consent, correction, erasure, retention and bounded retrieval. Preferences/inferences are data, never authority. | [[FR-132-inspect-and-control-persistent-assistant-memory]], #596 |
| Control and experience | Explicit controls distinguish disabling future triggers, stopping current work, revoking authority and erasing data. Public SDK/API reference app composes text, voice, files and generative UI with secure channel binding; reuse #449 and existing artifact/workspace issues. | [[FR-133-control-assistant-autonomy-and-lifecycle]], [[FR-135-continue-personal-work-across-modalities-and-channels]], [[FR-136-use-a-reference-personal-assistant-through-public-interfaces]], #598 |

## Delivery sequence and verification

1. Decide identity and release semantics (#593), implement stable discovery after review. Activity projection and run-scoped progress (#594) can proceed independently.
2. Durable messages and offline delivery (#595); baseline latency, logical-message deduplication and recovery.
3. Governed memory (#596) in parallel with #294's decision work. User-facing concerns and scheduling (#597) depend on approved S34 and underlying slices; no duplicate scheduler or Goal Supervisor.
4. Reference app (#598), integrating earlier slices and existing voice/IMS work. Test with deterministic model/provider mocks and crash, duplicate trigger, revocation and concurrent client fixtures. Add live integration only for provider-dependent claims.

Map [[QR-041-responsive-conversations-during-background-work]] to listener responsiveness; [[QR-042-reliable-offline-updates-and-activity-attribution]] to durable journal and activity identity; [[QR-043-long-lived-assistants-remain-efficient-and-portable]] to bounded context/replay and shared pools; [[QR-044-personal-context-and-notifications-respect-user-control]] to principal-scoped memory, grants and notifications; [[QR-045-assistant-upgrades-preserve-accepted-work]] to immutable revision selection. Reuse [[SOL-010-conversations-as-a-durable-journal-with-live-delivery]], [[SOL-012-the-goal-manager-reconciles-supervises-and-verifies-goals-in]], [[SOL-013-workload-specific-isolation-and-trusted-capability-enforcement]] and [[SOL-015-dependency-aware-agent-progressive-delivery]].

## Trade-offs and open decisions

One literal endless journal simplifies UX but increases retention/replay costs and conflicts with existing release pinning; prefer stable address with explicit segmentation or eligible new-run selection, chosen by ADR. A single assistant identity may reuse existing binding instead of adding a resource type. Keep message durability separate from physical notification delivery. Bounded deterministic trigger matching is preferred to continuous LLM monitoring; broad contextual opportunity discovery remains optional later work. Memory and notification retention, channel security, release eligibility, concern admission, budgets and reference quality thresholds need owner review. No claimed change to accepted ADRs.

## Principal-scoped shared definition

[[SOL-017-principal-aware-agent-instance-resolution]] defines the generic admission, personalization and authority contract consumed by this personal interaction profile. [#593](https://github.com/robotelos/robotelos/issues/593) remains responsible for stable address and release selection; [#640](https://github.com/robotelos/robotelos/issues/640) owns shared-definition context resolution. No per-customer authored definition or idle deployment.
