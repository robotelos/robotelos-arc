---
id: FR-079
type: functional-requirement
title: The chat shows that a reply was interrupted
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-003-robotelos-open-github-issues-2026-12-08]]"]
related: []
tags: [functional-requirement, issue-203]
stereotype: agile
level: story
parent: ["[[FR-010-script-the-platform-from-the-cli]]"]
building-blocks: []
priority: Should
lane: platform
order:
goal: []
delivery:
delivery-checked:
---

# The chat shows that a reply was interrupted

## Story

As a [[STK-003-agent-builder|agent builder]] I want **that the chat shows that a reply was interrupted**, so that **someone reading a conversation in the terminal chat sees each agent reply in full, even when the person cut it off**.

Issue: [robotelos#203](https://github.com/robotelos/robotelos/issues/203).

**Acceptance criteria.** > follows [[acceptance-criteria]]

- Given an interrupted agent message with heard text, when the chat renders it, then the output shows "(interrupted)" and the heard text.
- *(negative)* Given an agent message without a record, then the output is the same as before (golden comparison).
- *(negative)* Given a record with empty heard text, then the output shows "(interrupted)" and prints no heard text.

## Hierarchy

- **Parent:** see `parent:`.
- **Children:** none.

> [!note] Open points
> Owner decisions still open in the issue, if any, are not copied here.

## History
