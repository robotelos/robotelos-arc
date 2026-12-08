---
id: FR-012
type: functional-requirement
title: Publish an immutable release and pin it to new work
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-001-robotelos-prd-2026-12-02]]"]
related: []
tags: [functional-requirement]
stereotype: agile
level: feature
parent: ["[[FR-001-manage-agents-and-releases-declaratively]]"]
building-blocks: []
priority: Should
lane: backbone
order:
goal: []
delivery:
delivery-checked:
---

# Publish an immutable release and pin it to new work

## Story

As a [[STK-004-tenant-administrator|tenant administrator]] I want **to publish an immutable release and pin it to new work**, so that **the outcome named in the PRD holds**.

**PROBLEM / GOAL**

From the PRD; see the parent epic.

**Success metric(s).**

- Given a published release, when it is changed, then a new version is created and the published one stays unchanged.
- Given runs admitted under release 1, when release 2 is promoted, then those runs keep release 1.

**Scope.** see the parent epic.

## Hierarchy

- **Parent:** see `parent:`.
- **Children:** see `parent:` backlinks.

> [!note] Open points
> None.

## History
