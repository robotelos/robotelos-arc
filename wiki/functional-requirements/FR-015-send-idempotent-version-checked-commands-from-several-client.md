---
id: FR-015
type: functional-requirement
title: Send idempotent, version-checked commands from several clients
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: feature
parent: ["[[FR-002-converse-with-agents-from-any-client]]"]
building-blocks: []
priority: Must
lane: backbone
order:
goal: []
delivery:
delivery-checked:
---

# Send idempotent, version-checked commands from several clients

## Story

As a [[STK-002-customer-or-represented-party|customer]] I want **to send idempotent, version-checked commands from several clients**, so that **the outcome named in the PRD holds**.

**PROBLEM / GOAL**

From the PRD; see the parent epic.

**Success metric(s).**

- Given the same command delivered twice, when both arrive, then one receipt is recorded and the effect happens once.
- Given a stale version on an action, when it is sent, then it is refused.

**Scope.** see the parent epic.

## Hierarchy

- **Parent:** see `parent:`.
- **Children:** see `parent:` backlinks.

> [!note] Open points
> None.

## History
