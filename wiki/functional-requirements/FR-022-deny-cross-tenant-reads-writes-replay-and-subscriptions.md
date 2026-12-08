---
id: FR-022
type: functional-requirement
title: Deny cross-tenant reads, writes, replay and subscriptions
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: feature
parent: ["[[FR-005-isolate-tenants-and-authorize-every-access]]"]
building-blocks: []
priority: Must
lane: backbone
order:
goal: []
delivery:
delivery-checked:
---

# Deny cross-tenant reads, writes, replay and subscriptions

## Story

As a [[STK-004-tenant-administrator|tenant administrator]] I want **to deny cross-tenant reads, writes, replay and subscriptions**, so that **the outcome named in the PRD holds**.

**PROBLEM / GOAL**

From the PRD; see the parent epic.

**Success metric(s).**

- Given two tenants, when one reads, mutates, replays, links or subscribes to the other's rows or events, including after pooled-connection reuse and in background jobs, then access is denied.

**Scope.** see the parent epic.

## Hierarchy

- **Parent:** see `parent:`.
- **Children:** see `parent:` backlinks.

> [!note] Open points
> None.

## History
