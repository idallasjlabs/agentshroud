---
type: community
members: 8
---

# test_llm_proxy_failover.py

**Members:** 8 nodes

## Members
- [[.get_segment_provenance()]] - code - gateway/security/context_guard.py
- [[.record_segment()]] - code - gateway/security/context_guard.py
- [[.tag_segment()]] - code - gateway/security/context_guard.py
- [[ContextSegment]] - code - gateway/security/context_guard.py
- [[Create a provenance record for a context segment.]] - rationale - gateway/security/context_guard.py
- [[Return ordered list of provenance records for the session.]] - rationale - gateway/security/context_guard.py
- [[Tag a segment and append it to the session's provenance log.]] - rationale - gateway/security/context_guard.py
- [[Tagged provenance record for a context segment.]] - rationale - gateway/security/context_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_llm_proxy_failoverpy
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_Canvas Skill]]
- 2 edges to [[_COMMUNITY_SSHProxy]]
- 2 edges to [[_COMMUNITY_MiddlewareManager]]
- 2 edges to [[_COMMUNITY_compute_scorecard()]]
- 1 edge to [[_COMMUNITY_jira_weekly_review.py]]
- 1 edge to [[_COMMUNITY_AgentShroud Red Team Adversarial Tester]]

## Top bridge nodes
- [[ContextSegment]] - degree 12, connects to 5 communities
- [[.tag_segment()]] - degree 4, connects to 1 community
- [[.record_segment()]] - degree 4, connects to 1 community
- [[.get_segment_provenance()]] - degree 3, connects to 1 community