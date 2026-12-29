---
type: community
members: 6
---

# TestSecurityFeatures

**Members:** 6 nodes

## Members
- [[.test_has_timestamp()]] - code - gateway/tests/test_agentshroud_manager.py
- [[.test_invalid_version_format()]] - code - gateway/tests/test_agentshroud_manager.py
- [[.test_valid_version()]] - code - gateway/tests/test_agentshroud_manager.py
- [[Perform a security review before version change.      Checks     - Known CVEs f]] - rationale - gateway/tools/agentshroud_manager.py
- [[TestSecurityReview]] - code - gateway/tests/test_agentshroud_manager.py
- [[security_review()]] - code - gateway/tools/agentshroud_manager.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestSecurityFeatures
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_trivy_report.py]]
- 2 edges to [[_COMMUNITY_Skill UI Expert (UI)]]
- 1 edge to [[_COMMUNITY__process_inbound()]]
- 1 edge to [[_COMMUNITY_A2AGovernanceProxy]]

## Top bridge nodes
- [[security_review()]] - degree 9, connects to 3 communities
- [[TestSecurityReview]] - degree 4, connects to 1 community