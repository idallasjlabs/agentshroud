---
type: community
members: 9
---

# Any

**Members:** 9 nodes

## Members
- [[dot-get_global_stats()_1]] - code - gateway/security/tool_chain_analyzer.py
- [[dot-get_session_stats()_1]] - code - gateway/security/tool_chain_analyzer.py
- [[dot-sanitize_tool_params()]] - code - gateway/security/tool_chain_analyzer.py
- [[dot-score_reversibility()]] - code - gateway/security/tool_chain_analyzer.py
- [[Any_11]] - code
- [[Get global analyzer statistics.]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Get statistics for a session._1]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Return a reversibility score for the given tool call (1.0 = safe, 0.1 =…]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Scan tool parameters for injection payloads and return sanitized copy.]] - rationale - gateway/security/tool_chain_analyzer.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Any
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_ToolChainAnalyzer]]
- 2 edges to [[_COMMUNITY_tool_chain_analyzer.py]]
- 1 edge to [[_COMMUNITY_ChainPattern]]
- 1 edge to [[_COMMUNITY_dot-analyze_tool_call]]

## Top bridge nodes
- [[Any_11]] - degree 6, connects to 2 communities
- [[dot-sanitize_tool_params()]] - degree 4, connects to 2 communities
- [[dot-score_reversibility()]] - degree 4, connects to 2 communities
- [[dot-get_global_stats()_1]] - degree 3, connects to 1 community
- [[dot-get_session_stats()_1]] - degree 3, connects to 1 community
