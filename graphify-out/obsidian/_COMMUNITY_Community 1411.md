---
type: community
members: 8
---

# Community 1411

**Members:** 8 nodes

## Members
- [[._pipeline()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_block_clean_message_forwards()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_inbound_block()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_inbound_redact_unchanged()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_outbound_block()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_outbound_redact_unchanged()]] - code - gateway/tests/test_pipeline_unit.py
- [[SCRUM-202 enforcement_action=block must actually block in the pipeline.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[TestPIIBlockModeInPipeline]] - code - gateway/tests/test_pipeline_unit.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1411
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_Community 149]]
- 4 edges to [[_COMMUNITY_Community 7]]
- 4 edges to [[_COMMUNITY_Community 0]]

## Top bridge nodes
- [[TestPIIBlockModeInPipeline]] - degree 12, connects to 2 communities
- [[._pipeline()]] - degree 9, connects to 2 communities
- [[.test_block_clean_message_forwards()]] - degree 3, connects to 1 community
- [[.test_inbound_block()]] - degree 3, connects to 1 community
- [[.test_inbound_redact_unchanged()]] - degree 3, connects to 1 community