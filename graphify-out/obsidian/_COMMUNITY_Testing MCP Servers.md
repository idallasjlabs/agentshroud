---
type: community
members: 6
---

# Testing MCP Servers

**Members:** 6 nodes

## Members
- [[Test AWS Athena]] - document - .llm_settings/docs/MCP_ADDITIONAL_SERVICES.md
- [[Test AWS Glue]] - document - .llm_settings/docs/MCP_ADDITIONAL_SERVICES.md
- [[Test AWS RDS]] - document - .llm_settings/docs/MCP_ADDITIONAL_SERVICES.md
- [[Test AWS Step Functions]] - document - .llm_settings/docs/MCP_ADDITIONAL_SERVICES.md
- [[Test Zabbix]] - document - .llm_settings/docs/MCP_ADDITIONAL_SERVICES.md
- [[Testing MCP Servers]] - document - .llm_settings/docs/MCP_ADDITIONAL_SERVICES.md

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Testing_MCP_Servers
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_MCP Server Configuration for Additional Services]]

## Top bridge nodes
- [[Testing MCP Servers]] - degree 6, connects to 1 community
