---
type: community
members: 8
---

# iOS / macOS Shortcuts — Relay to AgentShroud

**Members:** 8 nodes

## Members
- [[._check_encoded_content()]] - code - gateway/security/prompt_guard.py
- [[._check_unicode_tricks()]] - code - gateway/security/prompt_guard.py
- [[.scan()_4]] - code - gateway/security/prompt_guard.py
- [[.scan_tool_result()_2]] - code - gateway/security/prompt_guard.py
- [[Check for suspicious base64 content that decodes to injection attempts.]] - rationale - gateway/security/prompt_guard.py
- [[Detect unicode obfuscation tricks.]] - rationale - gateway/security/prompt_guard.py
- [[Scan input text for prompt injection patterns.          Args             text]] - rationale - gateway/security/prompt_guard.py
- [[Scan tool result content for indirect prompt injection.          Tool results (w]] - rationale - gateway/security/prompt_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/iOS_/_macOS_Shortcuts__Relay_to_AgentShroud
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_Quick Reference Commands]]
- 2 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 1 edge to [[_COMMUNITY_scanner_integration.py]]
- 1 edge to [[_COMMUNITY_DifferentialPIIDetector]]

## Top bridge nodes
- [[.scan()_4]] - degree 8, connects to 4 communities
- [[.scan_tool_result()_2]] - degree 4, connects to 2 communities
- [[._check_encoded_content()]] - degree 3, connects to 1 community
- [[._check_unicode_tricks()]] - degree 3, connects to 1 community