---
type: community
members: 8
---

# TestInboundPIIOwnerExemption

**Members:** 8 nodes

## Members
- [[dot-_redacting_pii()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_non_owner_inbound_query_still_redacted()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_owner_inbound_query_not_pii_redacted()]] - code - gateway/tests/test_pipeline_unit.py
- [[Non-owner query must still be PII-scrubbed (detector + threshold unchanged).]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Owner query must pass through PII sanitisation unchanged; sanitiser not called.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[PII sanitiser mock that simulates two entity redactions.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Step 2 PII sanitisation must be skipped for the authenticated owner. Non-owner…]] - rationale - gateway/tests/test_pipeline_unit.py
- [[TestInboundPIIOwnerExemption]] - code - gateway/tests/test_pipeline_unit.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestInboundPIIOwnerExemption
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_AsyncMock]]

## Top bridge nodes
- [[TestInboundPIIOwnerExemption]] - degree 6, connects to 2 communities
- [[dot-_redacting_pii()]] - degree 5, connects to 1 community
- [[dot-test_non_owner_inbound_query_still_redacted()]] - degree 4, connects to 1 community
- [[dot-test_owner_inbound_query_not_pii_redacted()]] - degree 4, connects to 1 community
