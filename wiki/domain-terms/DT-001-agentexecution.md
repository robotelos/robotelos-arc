---
id: DT-001
type: domain-term
title: AgentExecution
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: ["[[DT-003-task]]", "[[DT-002-effect]]"]
tags: [domain-term]
aliases: [Run]
translations: {}
bounded-context: Data plane engine
agreed: false
stereotype:
---

# AgentExecution

**Definition.** One execution of an agent on behalf of a goal, with attempts
and fencing.

**In context.** The PRD (invariant 3.1, https://github.com/robotelos/robotelos/blob/main/docs/PRD.md) names AgentExecution as a
distinct identity. The engine's actual unit is the **Run**
(`robotelos_engine_runs`); the code uses "AgentExecution" only for the legacy
dispatch role and its `robotelos_executions` table (glossary, https://github.com/robotelos/robotelos/blob/main/docs/architecture/README.md).

**Distinguish from.** [[DT-003-task]] (one step of the run's plan) and the
AgentOperation (one row of the Operation ledger inside a run).

> [!warning] Contested
> Two words for one concept: product docs say AgentExecution, the engine says
> Run. Which one is the ubiquitous term is open.
