---
id: DT-011
type: domain-term
title: Tool
status: draft
created: 2026-12-08
updated: 2026-12-08
sources: ["[[raw/sources/SRC-004-robotelos-glossary-docs-architecture-readme-md-2026-12-08]]"]
related: []
tags: [domain-term]
aliases: []
translations: {}
bounded-context: What an agent is made of
agreed: false
stereotype:
---

# Tool

**Definition.** A function of an MCP server that a model can call.

**In context.** MCP servers are control-plane resources. In `react` the model calls tools directly; in `goal_task` a capability may be implemented by a tool through that path's own binding. As built: Resources `mcp_servers`, `mcp_tools` and their versions; service `McpServers`; client `runtime/controlplane/mcpclient`; mcp-servers-slice.md. Calling tools inside a run is not built (see robotelos-agent/README.md).

**Distinguish from.** See the robotelos glossary, section 2 (https://github.com/robotelos/robotelos/blob/main/docs/architecture/README.md).
