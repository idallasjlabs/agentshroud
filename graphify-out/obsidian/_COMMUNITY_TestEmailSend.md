---
type: community
members: 9
---

# TestEmailSend

**Members:** 9 nodes

## Members
- [[._apply_enforcement()]] - code - gateway/ingest_api/sanitizer.py
- [[._sanitize_presidio()]] - code - gateway/ingest_api/sanitizer.py
- [[._sanitize_regex()]] - code - gateway/ingest_api/sanitizer.py
- [[.sanitize()]] - code - gateway/ingest_api/sanitizer.py
- [[Apply monitorenforce + redactblock semantics to a redaction result.]] - rationale - gateway/ingest_api/sanitizer.py
- [[Detect PII in content and apply the enforcement action          Args]] - rationale - gateway/ingest_api/sanitizer.py
- [[RedactionResult_1]] - code - gateway/ingest_api/sanitizer.py
- [[Sanitize using Microsoft Presidio          Wraps synchronous Presidio calls in a]] - rationale - gateway/ingest_api/sanitizer.py
- [[Sanitize using regex patterns (fallback mode)          Detects         - US_SSN]] - rationale - gateway/ingest_api/sanitizer.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestEmailSend
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_Quick Reference Commands]]
- 4 edges to [[_COMMUNITY_Canvas Skill]]

## Top bridge nodes
- [[._sanitize_regex()]] - degree 6, connects to 2 communities
- [[.sanitize()]] - degree 7, connects to 1 community
- [[RedactionResult_1]] - degree 7, connects to 1 community
- [[._sanitize_presidio()]] - degree 5, connects to 1 community
- [[._apply_enforcement()]] - degree 4, connects to 1 community