---
id: FR-088
type: functional-requirement
title: A PostgreSQL lock wait ends at a set bound with a lock-timeout error
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-003-robotelos-open-github-issues-2026-12-08]]"]
related: []
tags: [functional-requirement, issue-215]
stereotype: agile
level: story
parent: ["[[FR-011-keep-the-platform-verifiably-correct]]"]
building-blocks: []
priority: Should
lane: platform
order:
goal: []
delivery:
delivery-checked:
---

# A PostgreSQL lock wait ends at a set bound with a lock-timeout error

## Story

As a [[STK-001-core-maintainer|core maintainer]] I want **that a PostgreSQL lock wait ends at a set bound with a lock-timeout error**, so that **some database operations wait for a lock that another request, a migration or a worker holds**.

Issue: [robotelos#215](https://github.com/robotelos/robotelos/issues/215).

**Acceptance criteria.** > follows [[acceptance-criteria]]

- See the issue; it states no numbered acceptance criteria.

## Hierarchy

- **Parent:** see `parent:`.
- **Children:** none.

> [!note] Open points
> Owner decisions still open in the issue, if any, are not copied here.

## History
