---
type: community
members: 11
---

# .sanitize_tool_result

**Members:** 11 nodes

## Members
- [[dot-_extract_dict_content()]] - code - gateway/security/tool_result_sanitizer.py
- [[dot-_extract_scannable_content()]] - code - gateway/security/tool_result_sanitizer.py
- [[dot-_log_redaction_audit()]] - code - gateway/security/tool_result_sanitizer.py
- [[dot-_reconstruct_result()]] - code - gateway/security/tool_result_sanitizer.py
- [[dot-sanitize_tool_result()]] - code - gateway/security/tool_result_sanitizer.py
- [[Any_11]] - code
- [[Extract text content from various tool result formats for PII scanning]] - rationale - gateway/security/tool_result_sanitizer.py
- [[Log PII redaction for audit trail without logging actual PII]] - rationale - gateway/security/tool_result_sanitizer.py
- [[Reconstruct the tool result with sanitized content]] - rationale - gateway/security/tool_result_sanitizer.py
- [[Recursively extract string content from dictionary]] - rationale - gateway/security/tool_result_sanitizer.py
- [[Sanitize a tool result for PII before it reaches the agent Args tool_name…]] - rationale - gateway/security/tool_result_sanitizer.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/sanitize_tool_result
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_RedactionResult]]

## Top bridge nodes
- [[dot-sanitize_tool_result()]] - degree 8, connects to 2 communities
- [[dot-_extract_scannable_content()]] - degree 7, connects to 1 community
- [[dot-_extract_dict_content()]] - degree 6, connects to 1 community
- [[Any_11]] - degree 5, connects to 1 community
- [[dot-_reconstruct_result()]] - degree 4, connects to 1 community
