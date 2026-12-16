---
type: community
members: 39
---

# BaseModel

**Members:** 39 nodes

## Members
- [[dot-get_entry()]] - code - gateway/ingest_api/ledger.py
- [[dot-query()]] - code - gateway/ingest_api/ledger.py
- [[dot-test_status_response_model()]] - code - gateway/tests/test_enhanced_status.py
- [[dot-test_status_response_monitor_mode()]] - code - gateway/tests/test_enhanced_status.py
- [[dot-test_status_response_optional_fields()]] - code - gateway/tests/test_enhanced_status.py
- [[AuthRequired_4]] - code
- [[BaseModel_10]] - code
- [[Detailed health check endpoint — authentication required. Returns full system…]] - rationale - gateway/ingest_api/routes/health.py
- [[EmailSendResponse]] - code - gateway/ingest_api/models.py
- [[Execute SSH command with validation and approval]] - rationale - gateway/ingest_api/main.py
- [[Fetch a single ledger entry by ID Args entry_id Entry UUID Returns…]] - rationale - gateway/ingest_api/ledger.py
- [[ForwardResponse]] - code - gateway/ingest_api/models.py
- [[Health check response with v0.8.0 security dashboard data]] - rationale - gateway/ingest_api/models.py
- [[LedgerEntry]] - code - gateway/ingest_api/models.py
- [[LedgerQueryResponse]] - code - gateway/ingest_api/models.py
- [[Minimal health check endpoint — no authentication required. Returns only basic…]] - rationale - gateway/ingest_api/routes/health.py
- [[Paginated ledger query results]] - rationale - gateway/ingest_api/models.py
- [[Query ledger entries with pagination and filters Args page Page number…]] - rationale - gateway/ingest_api/ledger.py
- [[Request to execute an SSH command]] - rationale - gateway/ingest_api/models.py
- [[Response after content is ingested, sanitized, and logged]] - rationale - gateway/ingest_api/models.py
- [[Response from POST emailsend.]] - rationale - gateway/ingest_api/models.py
- [[Response from POST sshwrite_file. success reflects whether the remote write…]] - rationale - gateway/ingest_api/models.py
- [[Response from SSH command execution]] - rationale - gateway/ingest_api/models.py
- [[SSHExecRequest]] - code - gateway/ingest_api/models.py
- [[SSHExecResponse]] - code - gateway/ingest_api/models.py
- [[SSHWriteFileResponse]] - code - gateway/ingest_api/models.py
- [[Single entry from the data ledger]] - rationale - gateway/ingest_api/models.py
- [[StatusResponse]] - code - gateway/ingest_api/models.py
- [[Test enhanced status endpoint with observatory mode and egress info.]] - rationale - gateway/tests/test_enhanced_status.py
- [[Test status response in monitor mode.]] - rationale - gateway/tests/test_enhanced_status.py
- [[Test that StatusResponse model accepts new fields.]] - rationale - gateway/tests/test_enhanced_status.py
- [[Test that new fields are optional (backward compat).]] - rationale - gateway/tests/test_enhanced_status.py
- [[TestEnhancedStatus]] - code - gateway/tests/test_enhanced_status.py
- [[_execute_and_record()]] - code - gateway/ingest_api/main.py
- [[get_7]] - code
- [[health_check()]] - code - gateway/ingest_api/routes/health.py
- [[health_check_detail()]] - code - gateway/ingest_api/routes/health.py
- [[ssh_exec()]] - code - gateway/ingest_api/main.py
- [[test_enhanced_status.py]] - code - gateway/tests/test_enhanced_status.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/BaseModel
SORT file.name ASC
```

## Connections to other communities
- 14 edges to [[_COMMUNITY_ingest_apimain.py]]
- 9 edges to [[_COMMUNITY_AgentTarget]]
- 7 edges to [[_COMMUNITY_test_security_integration.py]]
- 4 edges to [[_COMMUNITY_ForwardRequest]]
- 2 edges to [[_COMMUNITY_PIIConfig]]
- 2 edges to [[_COMMUNITY_ApprovalRequest]]
- 2 edges to [[_COMMUNITY_make_event]]
- 1 edge to [[_COMMUNITY_EnhancedApprovalQueue]]
- 1 edge to [[_COMMUNITY_SSHProxy]]
- 1 edge to [[_COMMUNITY_test_main_simple.py]]

## Top bridge nodes
- [[BaseModel_10]] - degree 17, connects to 6 communities
- [[ssh_exec()]] - degree 10, connects to 4 communities
- [[LedgerEntry]] - degree 8, connects to 3 communities
- [[LedgerQueryResponse]] - degree 7, connects to 3 communities
- [[EmailSendResponse]] - degree 5, connects to 3 communities
