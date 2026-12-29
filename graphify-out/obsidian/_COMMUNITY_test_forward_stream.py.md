---
type: community
members: 16
---

# test_forward_stream.py

**Members:** 16 nodes

## Members
- [[.get_segment_provenance()]] - code - gateway/security/context_guard.py
- [[.guard()]] - code - gateway/tests/test_context_guard.py
- [[.record_segment()]] - code - gateway/security/context_guard.py
- [[.tag_segment()]] - code - gateway/security/context_guard.py
- [[.test_empty_provenance_for_unknown_session()]] - code - gateway/tests/test_context_guard.py
- [[.test_segment_hash_integrity()]] - code - gateway/tests/test_context_guard.py
- [[.test_segment_provenance_ordering()]] - code - gateway/tests/test_context_guard.py
- [[.test_segment_tagging_basic()]] - code - gateway/tests/test_context_guard.py
- [[.test_separate_sessions_isolated()]] - code - gateway/tests/test_context_guard.py
- [[ContextSegment]] - code - gateway/security/context_guard.py
- [[Create a provenance record for a context segment.]] - rationale - gateway/security/context_guard.py
- [[Return ordered list of provenance records for the session.]] - rationale - gateway/security/context_guard.py
- [[Tag a segment and append it to the session's provenance log.]] - rationale - gateway/security/context_guard.py
- [[Tagged provenance record for a context segment.]] - rationale - gateway/security/context_guard.py
- [[TestSourceTagging]] - code - gateway/tests/test_context_guard.py
- [[test_context_guard.py]] - code - gateway/tests/test_context_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_forward_streampy
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_api.py]]
- 3 edges to [[_COMMUNITY_02-infrastructure]]
- 3 edges to [[_COMMUNITY_session-prompt-setup.sh]]
- 2 edges to [[_COMMUNITY_compute_scorecard()]]

## Top bridge nodes
- [[ContextSegment]] - degree 12, connects to 3 communities
- [[TestSourceTagging]] - degree 9, connects to 1 community
- [[.tag_segment()]] - degree 4, connects to 1 community
- [[.record_segment()]] - degree 4, connects to 1 community
- [[.get_segment_provenance()]] - degree 3, connects to 1 community