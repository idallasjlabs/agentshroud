---
type: community
members: 8
---

# TestPIIBlockModeInPipeline

**Members:** 8 nodes

## Members
- [[dot-_pipeline()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_block_clean_message_forwards()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_inbound_block()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_inbound_redact_unchanged()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_outbound_block()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_outbound_redact_unchanged()]] - code - gateway/tests/test_pipeline_unit.py
- [[SCRUM-202 enforcement_action=block must actually block in the pipeline.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[TestPIIBlockModeInPipeline]] - code - gateway/tests/test_pipeline_unit.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestPIIBlockModeInPipeline
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_lifespan.py]]
- 5 edges to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_test_e2e_proxy.py]]

## Top bridge nodes
- [[TestPIIBlockModeInPipeline]] - degree 12, connects to 2 communities
- [[dot-_pipeline()]] - degree 9, connects to 1 community
- [[dot-test_block_clean_message_forwards()]] - degree 3, connects to 1 community
- [[dot-test_inbound_block()]] - degree 3, connects to 1 community
- [[dot-test_inbound_redact_unchanged()]] - degree 3, connects to 1 community
