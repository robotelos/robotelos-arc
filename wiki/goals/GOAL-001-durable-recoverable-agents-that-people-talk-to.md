---
id: GOAL-001
type: goal
title: Durable, recoverable agents that people talk to
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: ["[[STK-001-core-maintainer]]", "[[DT-001-run]]", "[[DT-002-effect]]", "[[DT-003-task]]"]
tags: [goal]
stereotype: vision
beneficiary: ["[[STK-001-core-maintainer]]"]
short-title: Durable conversational agents
---

# Durable, recoverable agents that people talk to

## Vision

For **organizations that put AI agents in front of people** who **need the
work behind a conversation to survive failures, stay authorized and never
duplicate an external effect**, **Robotelos** is an **open source (Apache-2.0)
platform with a durable engine for versioned agent definitions** that **infers
goals from conversations, plans the tasks, carries them out through authorized
capabilities, and keeps the work and its external effects recoverable**.

Unlike running agents as plain Kubernetes workloads or building on an agent
SDK, Robotelos owns goals, tasks, authorization, effects and interaction state,
and can run fully self-hosted with no vendor-operated service in the path.

> [!assumption] Bootstrapped from the robotelos PRD sections 1 to 3
> (https://github.com/robotelos/robotelos/blob/main/docs/PRD.md) and the README tagline "Engineering purposeful autonomy". No
> workshop took place; [[STK-001-core-maintainer]] confirms or rewrites it.

**Objectives.** [[GOAL-002-no-accepted-work-lost-no-effect-duplicated]], [[GOAL-003-continue-any-conversation-on-any-client]], [[GOAL-004-tenants-never-see-each-other]], [[GOAL-005-install-and-run-fully-self-hosted]], [[GOAL-006-voice-conversations-as-reliable-as-text]], [[GOAL-007-planner-quality-proven-with-small-models]].

## Impact

- **Addressed stakeholders:** [[STK-001-core-maintainer]].
- **Served by:** projected from the FRs that name this goal.

> [!note] Open points
> None yet.
