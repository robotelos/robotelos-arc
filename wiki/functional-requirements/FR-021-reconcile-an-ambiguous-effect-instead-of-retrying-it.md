---
id: FR-021
type: functional-requirement
title: Reconcile an ambiguous effect instead of retrying it
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: feature
parent: ["[[FR-004-execute-work-durably-with-safe-effects]]"]
building-blocks: []
priority: Must
lane: backbone
order:
goal: []
delivery:
delivery-checked:
---

# Reconcile an ambiguous effect instead of retrying it

## Story

As a [[STK-005-operator|operator]] I want **to reconcile an ambiguous effect instead of retrying it**, so that **the outcome named in the PRD holds**.

**PROBLEM / GOAL**

From the PRD; see the parent epic.

**Success metric(s).**

- Given a fault after the provider committed but before the response is stored, when the run recovers, then the effect is UNKNOWN, is reconciled by idempotency key or evidence, and causes no duplicate booking.

**Scope.** see the parent epic.

## Hierarchy

- **Parent:** see `parent:`.
- **Children:** see `parent:` backlinks.

> [!note] Open points
> None.

## History
