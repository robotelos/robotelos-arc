---
id: FR-074
type: functional-requirement
title: A message shows whether it was interrupted
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-003-robotelos-open-github-issues-2026-12-08]]"]
related: []
tags: [functional-requirement, issue-196]
stereotype: agile
level: story
parent: ["[[FR-002-converse-with-agents-from-any-client]]"]
building-blocks: []
priority: Should
lane: platform
order:
goal: []
delivery:
delivery-checked:
---

# A message shows whether it was interrupted

## Story

As a [[STK-002-customer-or-represented-party|customer]] I want **that a message shows whether it was interrupted**, so that **go client code that reads a conversation cannot yet tell whether an agent reply was cut off, or how much of it was heard**.

Issue: [robotelos#196](https://github.com/robotelos/robotelos/issues/196).

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given a view that holds a heard record for message M, when the view is projected, then M carries interrupted true, the played length and the heard text.
- Given a call to MarkHeard with a message, played length, total length and heard text, then one robotelos.mark_heard command with those values is sent.
- *(negative)* Given a heard record whose event refers to an unknown message, then no message changes.
- *(negative)* Given a message with no record, then interrupted is false and the heard text is empty.

## Hierarchy

- **Parent:** see `parent:`.
- **Children:** none.

> [!note] Open points
> Owner decisions still open in the issue, if any, are not copied here.

## History
