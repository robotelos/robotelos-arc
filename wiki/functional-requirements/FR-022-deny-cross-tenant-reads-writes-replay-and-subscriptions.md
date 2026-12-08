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

As a [[STK-004-tenant-administrator|tenant administrator]] I want **to deny cross-tenant reads, writes, replay and subscriptions**, so that **my customers' data stays mine, whatever path a request or a background job takes**.

**PROBLEM / GOAL**

Tenants share tables and connection pools. Isolation has to hold for every kind of access, including replay, subscriptions, reused pooled connections and background jobs.

**Success metric(s).**

Cross-tenant accesses in the row-security and replay tests: 0.

**Acceptance criteria.** > follows [[acceptance-criteria]]

- **Given** two tenants **when** one reads, mutates, replays, links or subscribes to the other's rows or events, including after pooled-connection reuse and in background jobs **then** access is denied.

**Scope.** in: the behaviour above · out: what the parent epic and [[CTX-001-robotelos-platform-scope]] exclude.

## Hierarchy

- **Parent:** [[FR-005-isolate-tenants-and-authorize-every-access]].
- **Children:** none.

> [!note] Open points
> None.

## History
