---
id: FR-014
type: functional-requirement
title: Attach a client to a running conversation with snapshot and replay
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

# Attach a client to a running conversation with snapshot and replay

## Story

As a [[STK-002-customer-or-represented-party|customer]] I want **to attach a client to a running conversation with snapshot and replay**, so that **the outcome named in the PRD holds**.

**PROBLEM / GOAL**

From the PRD; see the parent epic.

**Success metric(s).**

- Given a running conversation, when a second client attaches, then it receives a snapshot at a committed watermark and the ordered events after its cursor, without resubmitting the last turn.
- Given a client disconnects, when another attaches, then both observe the same committed messages, progress and pending approval while execution continues once.

**Scope.** see the parent epic.

## Hierarchy

- **Parent:** see `parent:`.
- **Children:** see `parent:` backlinks.

> [!note] Open points
> None.

## History
