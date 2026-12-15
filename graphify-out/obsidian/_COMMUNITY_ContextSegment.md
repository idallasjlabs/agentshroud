---
type: community
members: 8
---

# ContextSegment

**Members:** 8 nodes

## Members
- [[dot-get_segment_provenance()]] - code - gateway/security/context_guard.py
- [[dot-record_segment()]] - code - gateway/security/context_guard.py
- [[dot-tag_segment()]] - code - gateway/security/context_guard.py
- [[ContextSegment]] - code - gateway/security/context_guard.py
- [[Create a provenance record for a context segment.]] - rationale - gateway/security/context_guard.py
- [[Return ordered list of provenance records for the session.]] - rationale - gateway/security/context_guard.py
- [[Tag a segment and append it to the session's provenance log.]] - rationale - gateway/security/context_guard.py
- [[Tagged provenance record for a context segment.]] - rationale - gateway/security/context_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ContextSegment
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_test_context_integrity.py]]
- 2 edges to [[_COMMUNITY_context_guard.py]]
- 1 edge to [[_COMMUNITY_TestContextIntegrityScorer]]
- 1 edge to [[_COMMUNITY_TestSourceTagging]]

## Top bridge nodes
- [[ContextSegment]] - degree 10, connects to 4 communities
- [[dot-record_segment()]] - degree 4, connects to 1 community
- [[dot-tag_segment()]] - degree 4, connects to 1 community
- [[dot-get_segment_provenance()]] - degree 3, connects to 1 community
