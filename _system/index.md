# Index

Content catalog, one line per page, grouped by type. The agent updates this on
every capture (`_system/workflows/capture.md`, step 7).

## Domain terms

- [[DT-001-run]] Run (alias AgentExecution)
- [[DT-002-effect]] Effect
- [[DT-003-task]] Task
- [[DT-004-goal]] Goal
- [[DT-005-conversation]] Conversation
- [[DT-006-agentoperation]] AgentOperation
- [[DT-007-taskresult]] TaskResult

## Goals

- [[GOAL-001-durable-recoverable-agents-that-people-talk-to]] Vision: durable, recoverable agents that people talk to

## Stakeholders

- [[STK-001-core-maintainer]] Core maintainer
- [[STK-002-customer-or-represented-party]] Customer or represented party
- [[STK-003-agent-builder]] Agent builder
- [[STK-004-tenant-administrator]] Tenant administrator
- [[STK-005-operator]] Operator
- [[STK-006-integrator]] Integrator

## Context

- [[CTX-001-robotelos-platform-scope]] Robotelos platform scope

## External interfaces

## Diagrams

## Functional requirements

## Quality requirements

- [[QR-001-accepted-work-survives-restarts-and-lost-clients]] Accepted work survives restarts and lost clients
- [[QR-002-no-duplicated-or-guessed-external-effects]] No duplicated or guessed external effects
- [[QR-003-tenant-isolation]] Tenant isolation
- [[QR-004-the-model-cannot-grant-authority]] The model cannot grant authority
- [[QR-005-executions-are-pinned-to-an-immutable-release]] Executions are pinned to an immutable release

## Constraints

- [[CON-001-project-language-is-english]] Project language is English
- [[CON-002-open-source-under-apache-2-0]] Open source under Apache-2.0
- [[CON-003-self-hostable-with-no-vendor-operated-service-in-the-path]] Self-hostable with no vendor-operated service in the path
- [[CON-004-projections-never-become-command-authority]] Projections never become command authority
- [[CON-005-adapters-never-redefine-domain-state]] Adapters never redefine domain state
- [[CON-006-go-control-plane-and-data-plane-on-postgresql]] Go control plane and data plane with separate PostgreSQL databases

## Resources

## Roadmap

## Building blocks

## Decisions

## Issues

## Sources

- [[SRC-001-robotelos-prd-2026-12-02]] Robotelos PRD (2026-12-02)
