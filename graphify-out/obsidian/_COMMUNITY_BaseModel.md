---
type: community
members: 28
---

# BaseModel

**Members:** 28 nodes

## Members
- [[dot-test_status_response_model()]] - code - gateway/tests/test_enhanced_status.py
- [[dot-test_status_response_monitor_mode()]] - code - gateway/tests/test_enhanced_status.py
- [[dot-test_status_response_optional_fields()]] - code - gateway/tests/test_enhanced_status.py
- [[AuthRequired_4]] - code
- [[BaseModel_12]] - code
- [[Detailed health check endpoint — authentication required. Returns full system…]] - rationale - gateway/ingest_api/routes/health.py
- [[EmailSendResponse]] - code - gateway/ingest_api/models.py
- [[ForwardResponse]] - code - gateway/ingest_api/models.py
- [[Health check response with v0.8.0 security dashboard data]] - rationale - gateway/ingest_api/models.py
- [[LedgerQueryResponse]] - code - gateway/ingest_api/models.py
- [[Minimal health check endpoint — no authentication required. Returns only basic…]] - rationale - gateway/ingest_api/routes/health.py
- [[Paginated ledger query results]] - rationale - gateway/ingest_api/models.py
- [[Request to execute an SSH command]] - rationale - gateway/ingest_api/models.py
- [[Response after content is ingested, sanitized, and logged]] - rationale - gateway/ingest_api/models.py
- [[Response from POST emailsend.]] - rationale - gateway/ingest_api/models.py
- [[Response from POST sshwrite_file. success reflects whether the remote write…]] - rationale - gateway/ingest_api/models.py
- [[SSHExecRequest]] - code - gateway/ingest_api/models.py
- [[SSHWriteFileResponse]] - code - gateway/ingest_api/models.py
- [[StatusResponse]] - code - gateway/ingest_api/models.py
- [[Test enhanced status endpoint with observatory mode and egress info.]] - rationale - gateway/tests/test_enhanced_status.py
- [[Test status response in monitor mode.]] - rationale - gateway/tests/test_enhanced_status.py
- [[Test that StatusResponse model accepts new fields.]] - rationale - gateway/tests/test_enhanced_status.py
- [[Test that new fields are optional (backward compat).]] - rationale - gateway/tests/test_enhanced_status.py
- [[TestEnhancedStatus]] - code - gateway/tests/test_enhanced_status.py
- [[get_8]] - code
- [[health_check()_1]] - code - gateway/ingest_api/routes/health.py
- [[health_check_detail()]] - code - gateway/ingest_api/routes/health.py
- [[test_enhanced_status.py]] - code - gateway/tests/test_enhanced_status.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/BaseModel
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 6 edges to [[_COMMUNITY_ingest_apimain.py]]
- 5 edges to [[_COMMUNITY_forward.py]]
- 4 edges to [[_COMMUNITY_GatewayConfig]]
- 2 edges to [[_COMMUNITY_PIIConfig]]
- 1 edge to [[_COMMUNITY_ApprovalRequest]]
- 1 edge to [[_COMMUNITY_ForwardRequest]]
- 1 edge to [[_COMMUNITY_AgentTarget]]
- 1 edge to [[_COMMUNITY_test_main_simple.py]]

## Top bridge nodes
- [[BaseModel_12]] - degree 17, connects to 9 communities
- [[LedgerQueryResponse]] - degree 7, connects to 3 communities
- [[EmailSendResponse]] - degree 5, connects to 2 communities
- [[SSHExecRequest]] - degree 5, connects to 2 communities
- [[SSHWriteFileResponse]] - degree 5, connects to 2 communities
