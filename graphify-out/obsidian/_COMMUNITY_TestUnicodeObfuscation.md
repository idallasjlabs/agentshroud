---
type: community
members: 4
---

# TestUnicodeObfuscation

**Members:** 4 nodes

## Members
- [[dot-test_rtl_override_detected()]] - code - gateway/tests/test_tool_result_injection.py
- [[dot-test_zero_width_chars_dont_bypass_detection()]] - code - gateway/tests/test_tool_result_injection.py
- [[TestUnicodeObfuscation]] - code - gateway/tests/test_tool_result_injection.py
- [[Zero-width chars are stripped by normalize_input, so injection is still caught.]] - rationale - gateway/tests/test_tool_result_injection.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestUnicodeObfuscation
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_test_tool_result_injection.py]]
- 1 edge to [[_COMMUNITY_tool_result_injection.py]]

## Top bridge nodes
- [[TestUnicodeObfuscation]] - degree 4, connects to 2 communities
