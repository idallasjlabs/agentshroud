---
type: community
members: 9
---

# .sanitize

**Members:** 9 nodes

## Members
- [[dot-_extract_code_blocks()]] - code - gateway/security/tool_result_sanitizer_enhanced.py
- [[dot-_restore_code_blocks()]] - code - gateway/security/tool_result_sanitizer_enhanced.py
- [[dot-sanitize()_2]] - code - gateway/security/tool_result_sanitizer_enhanced.py
- [[dot-sanitize_links()]] - code - gateway/security/tool_result_sanitizer_enhanced.py
- [[Extract code blocks to preserve them during sanitization.]] - rationale - gateway/security/tool_result_sanitizer_enhanced.py
- [[Remove or warn about markdown links pointing to non-allowlisted domains.]] - rationale - gateway/security/tool_result_sanitizer_enhanced.py
- [[Restore code blocks after sanitization.]] - rationale - gateway/security/tool_result_sanitizer_enhanced.py
- [[Sanitize tool result content by filtering markdown links and images. Args…]] - rationale - gateway/security/tool_result_sanitizer_enhanced.py
- [[replace_code_block()]] - code - gateway/security/tool_result_sanitizer_enhanced.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/sanitize
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_ToolResultSanitizer]]
- 2 edges to [[_COMMUNITY_dot-_is_domain_allowed]]

## Top bridge nodes
- [[dot-sanitize()_2]] - degree 6, connects to 2 communities
- [[dot-sanitize_links()]] - degree 4, connects to 2 communities
- [[dot-_extract_code_blocks()]] - degree 4, connects to 1 community
- [[dot-_restore_code_blocks()]] - degree 3, connects to 1 community
