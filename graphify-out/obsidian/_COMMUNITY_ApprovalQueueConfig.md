---
type: community
members: 67
---

# ApprovalQueueConfig

**Members:** 67 nodes

## Members
- [[NOTE Called within _lock context]] - rationale - gateway/approval_queue/queue.py
- [[dot-__init__()_17]] - code - gateway/approval_queue/queue.py
- [[dot-_append_audit_event()]] - code - gateway/approval_queue/queue.py
- [[dot-_expire_stale()]] - code - gateway/approval_queue/queue.py
- [[dot-_load_pending_store()]] - code - gateway/approval_queue/queue.py
- [[dot-_persist_pending_store()]] - code - gateway/approval_queue/queue.py
- [[dot-broadcast()]] - code - gateway/approval_queue/queue.py
- [[dot-cleanup_decided()]] - code - gateway/approval_queue/queue.py
- [[dot-connect()]] - code - gateway/approval_queue/queue.py
- [[dot-decide()]] - code - gateway/approval_queue/queue.py
- [[dot-disconnect()]] - code - gateway/approval_queue/queue.py
- [[dot-get_pending()]] - code - gateway/approval_queue/queue.py
- [[dot-submit()]] - code - gateway/approval_queue/queue.py
- [[Accept a WebSocket connection and add to connected set Args websocket…]] - rationale - gateway/approval_queue/queue.py
- [[Add an action to the approval queue Args request Approval request from agent…]] - rationale - gateway/approval_queue/queue.py
- [[Agent with low trust cannot perform elevated actions.]] - rationale - gateway/tests/test_security_integration.py
- [[Any_8]] - code
- [[Approval Queue Stress Tests — concurrent requests and timeouts.]] - rationale - gateway/tests/test_approval_stress.py
- [[Approval queue configuration]] - rationale - gateway/ingest_api/config.py
- [[ApprovalQueue]] - code - gateway/approval_queue/queue.py
- [[ApprovalQueueConfig]] - code - gateway/ingest_api/config.py
- [[Best-effort JSONL persistence for queue lifecycle events.]] - rationale - gateway/approval_queue/queue.py
- [[Check all pending items and expire those past timeout Returns List of expired…]] - rationale - gateway/approval_queue/queue.py
- [[Clean message flows through entire pipeline without issues.]] - rationale - gateway/tests/test_security_integration.py
- [[Config with all security modules enabled.]] - rationale - gateway/tests/test_security_integration.py
- [[Even if trust allows an action, egress filter blocks unauthorized destinations.]] - rationale - gateway/tests/test_security_integration.py
- [[Get all pending (not expired, not decided) items First expires any stale items.…]] - rationale - gateway/approval_queue/queue.py
- [[In-memory approval queue with WebSocket notifications Actions requiring…]] - rationale - gateway/approval_queue/queue.py
- [[Initialize approval queue Args config Approval queue configuration mfa_guard…]] - rationale - gateway/approval_queue/queue.py
- [[Load queue items from store file when present.]] - rationale - gateway/approval_queue/queue.py
- [[Message with PII gets sanitized and logged correctly.]] - rationale - gateway/tests/test_security_integration.py
- [[Multiple messages through pipeline concurrently — thread safety.]] - rationale - gateway/tests/test_security_integration.py
- [[Outbound responses have credentials blocked for untrusted sources.]] - rationale - gateway/tests/test_security_integration.py
- [[Persist queue items to disk for restart durability (best effort). Uses atomic…]] - rationale - gateway/approval_queue/queue.py
- [[Process an approval decision Args request_id Request UUID approved Whether…]] - rationale - gateway/approval_queue/queue.py
- [[Remove a WebSocket connection from connected set Args websocket WebSocket…]] - rationale - gateway/approval_queue/queue.py
- [[Remove decided (approvedrejectedexpired) items older than max_age_seconds.…]] - rationale - gateway/approval_queue/queue.py
- [[Security Module Integration Tests — full pipeline end-to-end.]] - rationale - gateway/tests/test_security_integration.py
- [[Send a JSON message to all connected WebSocket clients Silently removes clients…]] - rationale - gateway/approval_queue/queue.py
- [[Sensitive audit data can be encrypted at rest.]] - rationale - gateway/tests/test_security_integration.py
- [[WebSocket]] - code
- [[When both PII sanitizer and prompt guard detect issues.]] - rationale - gateway/tests/test_security_integration.py
- [[approval_queue()]] - code - gateway/tests/test_security_integration.py
- [[asyncio_10]] - code
- [[encrypted_store()]] - code - gateway/tests/test_security_integration.py
- [[fixture_10]] - code
- [[full_pipeline_config()]] - code - gateway/tests/test_security_integration.py
- [[ledger()_1]] - code - gateway/tests/test_security_integration.py
- [[parametrize_4]] - code
- [[process_message()]] - code - gateway/tests/test_security_integration.py
- [[prompt_guard()]] - code - gateway/tests/test_security_integration.py
- [[queue()]] - code - gateway/tests/test_approval_stress.py
- [[queue.py]] - code - gateway/approval_queue/queue.py
- [[sanitizer()_2]] - code - gateway/tests/test_security_integration.py
- [[sk- key families with hyphensunderscores were missed by a-zA-Z0-9{20,}.]] - rationale - gateway/tests/test_security_integration.py
- [[test_approval_stress.py]] - code - gateway/tests/test_approval_stress.py
- [[test_egress_blocks_unauthorized_after_trust_check()]] - code - gateway/tests/test_security_integration.py
- [[test_encrypted_store_in_pipeline()]] - code - gateway/tests/test_security_integration.py
- [[test_full_pipeline_clean_message()]] - code - gateway/tests/test_security_integration.py
- [[test_full_pipeline_pii_message()]] - code - gateway/tests/test_security_integration.py
- [[test_hyphenated_sk_keys_are_blocked()]] - code - gateway/tests/test_security_integration.py
- [[test_pii_and_prompt_guard_both_trigger()]] - code - gateway/tests/test_security_integration.py
- [[test_pipeline_concurrent_messages()]] - code - gateway/tests/test_security_integration.py
- [[test_response_credential_blocking()]] - code - gateway/tests/test_security_integration.py
- [[test_security_integration.py]] - code - gateway/tests/test_security_integration.py
- [[test_trust_insufficient_action_blocked()]] - code - gateway/tests/test_security_integration.py
- [[trust_manager()]] - code - gateway/tests/test_security_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ApprovalQueueConfig
SORT file.name ASC
```

## Connections to other communities
- 28 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 17 edges to [[_COMMUNITY_AgentTarget]]
- 16 edges to [[_COMMUNITY_ApprovalRequest]]
- 12 edges to [[_COMMUNITY_test_mfa_guard.py]]
- 10 edges to [[_COMMUNITY_lifespan.py]]
- 8 edges to [[_COMMUNITY_DataLedger]]
- 7 edges to [[_COMMUNITY_PIIConfig]]
- 5 edges to [[_COMMUNITY_EgressPolicy]]
- 5 edges to [[_COMMUNITY_SSHProxy]]
- 4 edges to [[_COMMUNITY_ContainerSnapshot]]
- 3 edges to [[_COMMUNITY_EncryptedStore]]
- 3 edges to [[_COMMUNITY_test_edge_pipeline.py]]
- 3 edges to [[_COMMUNITY_test_edge_e2e_sdk.py]]
- 3 edges to [[_COMMUNITY_EgressFilter]]
- 3 edges to [[_COMMUNITY_PromptGuard]]
- 2 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_TrustLevel]]
- 2 edges to [[_COMMUNITY_EgressFilterConfig]]
- 1 edge to [[_COMMUNITY_SecurityPipeline]]
- 1 edge to [[_COMMUNITY_MCPPolicyEngine]]
- 1 edge to [[_COMMUNITY_deep_security_test]]
- 1 edge to [[_COMMUNITY_test_soc_realtime_coverage.py]]
- 1 edge to [[_COMMUNITY_ProgressiveTrustConfig]]

## Top bridge nodes
- [[test_security_integration.py]] - degree 50, connects to 13 communities
- [[ApprovalQueueConfig]] - degree 50, connects to 10 communities
- [[queue.py]] - degree 16, connects to 7 communities
- [[ApprovalQueue]] - degree 41, connects to 6 communities
- [[test_approval_stress.py]] - degree 17, connects to 4 communities
