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

## Solution strategy

- [[SOL-001-durable-engine-with-separate-planes-on-postgresql]] Durable engine with separate planes on PostgreSQL

## Building blocks

- [[BB-001-control-plane]] Control plane
- [[BB-002-data-plane]] Data plane
- [[BB-003-harness]] Harness
- [[BB-004-fleet-agent]] Fleet agent
- [[BB-005-operator]] Operator
- [[BB-006-web-ui]] Web UI
- [[BB-007-cli]] CLI
- [[BB-008-mcp-server]] MCP server

## Decisions

- [[DR-001-runtime-harness-execution-hosts-and-durability]] Runtime, Harness, execution hosts, and durability
- [[DR-002-engine-owned-progression-and-a-single-operation-ledger]] Engine-owned progression and a single Operation ledger
- [[DR-003-scale-out-with-table-partitioning-read-replicas-and-citus]] Scale out with table partitioning, read replicas and Citus
- [[DR-004-retention-erasure-and-gdpr]] Retention, erasure and GDPR
- [[DR-005-secrets-and-credential-encryption-on-aws]] Secrets and credential encryption on AWS
- [[DR-006-the-opentelemetry-api-is-allowed-in-the-core-packages]] The OpenTelemetry API is allowed in the core packages
- [[DR-007-web-architecture-and-identity]] Web architecture and identity
- [[DR-008-license-strategy]] License strategy
- [[DR-009-genkit-go-provides-model-access-tool-calling-mcp-and-skills]] Genkit Go provides model access, tool calling, MCP and skills, under the engine
- [[DR-010-delivery-layer-for-the-robotelos-conversation-protocol]] Delivery layer for the Robotelos Conversation Protocol
- [[DR-011-two-servers-the-control-plane-and-the-data-plane]] Two servers, the control plane and the data plane
- [[DR-012-next-js-web-application-with-go-control-api]] Next.js web application with Go Control API
- [[DR-013-separate-control-plane-and-data-plane-databases-with-a-compi]] Separate control plane and data plane databases, with a compiled flat release
- [[DR-014-shared-runtime-pools-no-workload-per-agent]] Shared runtime pools, no workload per agent
- [[DR-015-fleet-sync-by-watch-manifest-and-observation-and-a-synced-or]] Fleet sync by watch, manifest and observation, and a synced-or-not view
- [[DR-016-openbao-as-a-portable-secrets-and-key-backend]] OpenBao as a portable secrets and key backend
- [[DR-017-control-plane-background-work-stays-on-postgresql-rows-no-ri]] Control plane background work stays on PostgreSQL rows: no River, no DBOS
- [[DR-018-agent-rollouts-and-promotions-as-desired-state-resources]] Agent rollouts and promotions as desired-state resources
- [[DR-019-capabilities-as-control-plane-resources-and-the-release-capa]] Capabilities as control-plane resources and the release capability list (goal_task only)
- [[DR-020-personal-profile-avatars]] Personal profile avatars
- [[DR-021-self-service-delete-personal-account]] Self-service delete personal account
- [[DR-022-two-execution-strategies-goal-task-and-react-separate-and-co]] Two execution strategies, `goal_task` and `react`: separate and comparable
- [[DR-023-the-in-process-step-executor-and-the-harness-message-set-mod]] The in-process step executor and the harness message set (`Model`, `Invoke`, `Emit`, `Yield`)
- [[DR-024-execution-providers-sandboxes-and-webassembly]] Execution providers, sandboxes and WebAssembly
- [[DR-025-agent-visibility-addressing-and-tenant-isolation-on-the-data]] Agent visibility, addressing and tenant isolation on the data plane
- [[DR-026-react-on-the-operation-ledger-mapping-serving-connections-se]] ReAct on the Operation ledger: mapping, serving connections, secret resolver, lease handling
- [[DR-027-delegated-credentials-for-mcp-servers-broker]] Delegated credentials for MCP servers (broker)
- [[DR-028-persistence-of-task-and-effect-derived-from-the-plan-and-the]] Persistence of Task and Effect: derived from the plan and the Operation ledger, no tables of their own
- [[DR-029-typed-ports-derivation-and-progressive-disclosure]] Typed ports, derivation and progressive disclosure
- [[DR-030-measurement-and-the-small-model-benchmark-protocol]] Measurement and the small-model benchmark protocol
- [[DR-031-delegated-identity-for-engine-calls-to-the-control-api-and-c]] Delegated identity for engine calls to the Control API, and claim-based Control API tokens
- [[DR-032-the-built-in-agent-is-a-platform-customer-the-engine-is-the]] The built-in agent is a platform customer; the engine is the only Goal authority; a revision preserves effects
- [[DR-033-version-retention-unused-old-versions-are-purged-by-a-housek]] Version retention: unused old versions are purged by a housekeeping job
- [[DR-034-mcp-connection-changes-roll-out-on-the-connection-with-versi]] MCP connection changes roll out on the connection, with versioned credentials
- [[DR-035-monorepo-application-and-module-boundaries]] Monorepo application and module boundaries
- [[DR-036-the-robotelos-assistant-starts-as-a-react-agent]] The Robotelos Assistant starts as a `react` agent
- [[DR-037-fleet-agent-and-kubernetes-operator-ownership]] Fleet agent and Kubernetes operator ownership
- [[DR-038-provided-agents-one-account-s-agent-offered-to-every-account]] Provided agents: one account's agent offered to every account
- [[DR-039-fine-grained-authorization-extend-the-native-model-no-relati]] Fine-grained authorization: extend the native model, no relationship store now
- [[DR-040-party-access-to-agents]] Party access to agents
- [[DR-041-release-versioning-and-publishing]] Release versioning and publishing
- [[DR-042-voice-barge-in-heard-state-v3b-and-turn-detection-v3c]] Voice barge-in, heard state (V3b) and turn detection (V3c)
- [[DR-043-web-console-distribution-next-js-server-static-export-or-go]] Web console distribution: Next.js server, static export or Go-served SPA
- [[DR-044-test-call-audio-is-recorded-only-at-the-simulated-caller-and]] Test-call audio is recorded only at the simulated caller and never stored in the product

## Issues

## Sources

- [[SRC-001-robotelos-prd-2026-12-02]] Robotelos PRD (2026-12-02)
- [[SRC-002-robotelos-adrs-and-adr-index-2026-12-08]] Robotelos ADRs and ADR index (2026-12-08)
