---
type: community
members: 5
---

# health_report.py

**Members:** 5 nodes

## Members
- [[If openai_to_gemini_request raises, the request must still be     forwarded (unm]] - rationale - gateway/tests/test_gemini_via_openai_path.py
- [[The combined path v1chatcompletions with model=gemini- must end     up POST]] - rationale - gateway/tests/test_gemini_via_openai_path.py
- [[test_gemini_via_openai_path.py]] - code - gateway/tests/test_gemini_via_openai_path.py
- [[test_proxy_gemini_translation_failure_falls_through_gracefully()]] - code - gateway/tests/test_gemini_via_openai_path.py
- [[test_proxy_rewrites_gemini_via_openai_path()]] - code - gateway/tests/test_gemini_via_openai_path.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/health_reportpy
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_WebProxyConfig]]

## Top bridge nodes
- [[test_proxy_rewrites_gemini_via_openai_path()]] - degree 3, connects to 1 community
- [[test_proxy_gemini_translation_failure_falls_through_gracefully()]] - degree 3, connects to 1 community