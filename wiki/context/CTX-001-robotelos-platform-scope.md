---
id: CTX-001
type: context
title: Robotelos platform scope
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: []
tags: [context]
kind: business
diagram: generated
---

# Robotelos platform scope

**Diagram.** _Projected_ — generated from the external interfaces (`EIF.flows`) and the
user roles' `provides:`/`receives:` edges; not hand-maintained here.

**In scope.** A durable engine and control plane for versioned agent definitions: separate control plane and data plane processes; PostgreSQL persistence with row security; immutable agent releases, environments, deployments, staged rollout, pause, drain and rollback; admission and execution with leases and fencing; hierarchical goals and tasks with per-agent planning and bounded delegation; deterministic compilation of semantic plans into executable behavior; capability mediation, typed human approvals, effect idempotency, audit, budgets and reconciliation; an account-scoped interaction stream with replay; provider and transport adapters (candidates A2A, MCP, AG-UI/A2UI, voice); an execution-provider seam; full self-hosting.

**Out of scope.**
- Reimplementing a consensus system, Kubernetes, an agent SDK or a sandbox.
- A general workflow visual editor.
- Unrestricted autonomous purchasing.
- Atomic rollback across external vendors.
- A dedicated process or Kubernetes Pod per execution by default.
- Wire compatibility with another product's client/server contract.

**External interfaces.** Not captured yet: model providers, MCP servers, identity provider, secret store, Kubernetes and Agent Substrate are candidates.

**User roles.**
- [[STK-002-customer-or-represented-party]] — Customer or represented party
- [[STK-003-agent-builder]] — Agent builder
- [[STK-004-tenant-administrator]] — Tenant administrator
- [[STK-005-operator]] — Operator
- [[STK-006-integrator]] — Integrator

**Explanation.** Robotelos owns the customer-facing work and authority model; Kubernetes, kagent, Agent Substrate and AX are infrastructure or design references (PRD section 1).

> [!note] Open points
> External interfaces are not captured yet.
