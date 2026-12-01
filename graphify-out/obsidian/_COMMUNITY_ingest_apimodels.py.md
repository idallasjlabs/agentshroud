---
type: community
members: 119
---

# ingest_api/models.py

**Members:** 119 nodes

## Members
- [[dot-__init__()_98]] - code - gateway/security/tool_result_sanitizer.py
- [[dot-__init__()_99]] - code - gateway/security/tool_result_sanitizer.py
- [[dot-_apply_enforcement()]] - code - gateway/ingest_api/sanitizer.py
- [[dot-_close_middleware_after()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-_extract_dict_content()]] - code - gateway/security/tool_result_sanitizer.py
- [[dot-_extract_scannable_content()]] - code - gateway/security/tool_result_sanitizer.py
- [[dot-_get_sanitizer_for_tool()]] - code - gateway/security/tool_result_sanitizer.py
- [[dot-_log_redaction_audit()]] - code - gateway/security/tool_result_sanitizer.py
- [[dot-_reconstruct_result()]] - code - gateway/security/tool_result_sanitizer.py
- [[dot-_resolve_threshold()]] - code - gateway/ingest_api/sanitizer.py
- [[dot-_sanitize_presidio()]] - code - gateway/ingest_api/sanitizer.py
- [[dot-_sanitize_regex()]] - code - gateway/ingest_api/sanitizer.py
- [[dot-default_config()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-get_config_for_tool()]] - code - gateway/security/tool_result_sanitizer.py
- [[dot-get_entry()]] - code - gateway/ingest_api/ledger.py
- [[dot-mock_config()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-query()]] - code - gateway/ingest_api/ledger.py
- [[dot-sanitize()_1]] - code - gateway/ingest_api/sanitizer.py
- [[dot-sanitize_tool_result()]] - code - gateway/security/tool_result_sanitizer.py
- [[dot-sanitizer()_3]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_default_config()_4]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_email_content_scanning()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_empty_content_handling()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_extract_scannable_content_dict()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_extract_scannable_content_list()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_extract_scannable_content_string()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_icloud_contact_scanning()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_initialization()_3]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_process_tool_result_no_sanitizer()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_process_tool_result_sanitizer_error()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_process_tool_result_success()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_sanitize_dict_with_pii()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_sanitize_disabled()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_sanitize_string_with_pii()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_tool_specific_config()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_tool_specific_configuration()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-tool_config()]] - code - gateway/tests/test_tool_result_pii.py
- [[Any_40]] - code
- [[Apply monitorenforce + redactblock semantics to a redaction result.]] - rationale - gateway/ingest_api/sanitizer.py
- [[ApprovalDecision]] - code - gateway/ingest_api/models.py
- [[BaseModel_8]] - code
- [[Default PII configuration for tests]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Detect PII in content and apply the enforcement action Args content Text to…]] - rationale - gateway/ingest_api/sanitizer.py
- [[EmailSendResponse]] - code - gateway/ingest_api/models.py
- [[Extract text content from various tool result formats for PII scanning]] - rationale - gateway/security/tool_result_sanitizer.py
- [[Fetch a single ledger entry by ID Args entry_id Entry UUID Returns…]] - rationale - gateway/ingest_api/ledger.py
- [[ForwardResponse]] - code - gateway/ingest_api/models.py
- [[Get PII config for a specific tool, applying overrides if configured]] - rationale - gateway/security/tool_result_sanitizer.py
- [[Get or create a PIISanitizer instance for the specified tool]] - rationale - gateway/security/tool_result_sanitizer.py
- [[Individual redaction record]] - rationale - gateway/ingest_api/models.py
- [[LedgerEntry]] - code - gateway/ingest_api/models.py
- [[LedgerQueryResponse]] - code - gateway/ingest_api/models.py
- [[Log PII redaction for audit trail without logging actual PII]] - rationale - gateway/security/tool_result_sanitizer.py
- [[Mock configuration for middleware tests]] - rationale - gateway/tests/test_tool_result_pii.py
- [[PII configuration with per-tool overrides]] - rationale - gateway/security/tool_result_sanitizer.py
- [[Paginated ledger query results]] - rationale - gateway/ingest_api/models.py
- [[Query ledger entries with pagination and filters Args page Page number…]] - rationale - gateway/ingest_api/ledger.py
- [[Reconstruct the tool result with sanitized content]] - rationale - gateway/security/tool_result_sanitizer.py
- [[Recursively extract string content from dictionary]] - rationale - gateway/security/tool_result_sanitizer.py
- [[RedactionDetail]] - code - gateway/ingest_api/models.py
- [[RedactionResult_1]] - code - gateway/ingest_api/models.py
- [[Request to execute an SSH command]] - rationale - gateway/ingest_api/models.py
- [[Request to write file content to an allowlisted SSH host. Unlike…]] - rationale - gateway/ingest_api/models.py
- [[Response after content is ingested, sanitized, and logged]] - rationale - gateway/ingest_api/models.py
- [[Response from POST emailsend.]] - rationale - gateway/ingest_api/models.py
- [[Response from POST sshwrite_file. success reflects whether the remote write…]] - rationale - gateway/ingest_api/models.py
- [[Result of PII sanitization]] - rationale - gateway/ingest_api/models.py
- [[Return the effective confidence threshold for one call (raise-only). The…]] - rationale - gateway/ingest_api/sanitizer.py
- [[SSHExecRequest]] - code - gateway/ingest_api/models.py
- [[SSHWriteFileRequest]] - code - gateway/ingest_api/models.py
- [[SSHWriteFileResponse]] - code - gateway/ingest_api/models.py
- [[Sanitize a tool result for PII before it reaches the agent Args tool_name…]] - rationale - gateway/security/tool_result_sanitizer.py
- [[Sanitize using Microsoft Presidio Wraps synchronous Presidio calls in…]] - rationale - gateway/ingest_api/sanitizer.py
- [[Sanitize using regex patterns (fallback mode) Detects - US_SSN XXX-XX-XXXX -…]] - rationale - gateway/ingest_api/sanitizer.py
- [[Single entry from the data ledger]] - rationale - gateway/ingest_api/models.py
- [[Test ApprovalDecision with valid data]] - rationale - gateway/tests/test_main_simple.py
- [[Test content extraction from dictionary results]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test content extraction from list results]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test content extraction from string results]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test default configuration]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test handling of empty or whitespace-only content]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test integration with MiddlewareManager]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test realistic tool result scenarios]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test sanitizer initialization]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test sanitizer when disabled]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test sanitizing dictionary content with PII]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test sanitizing string content with PII]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test scanning email content for sensitive data]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test scanning iCloud contact data for PII]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test successful tool result processing]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test that different tools get different PII configurations]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test the ToolResultPIIConfig configuration class]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test the ToolResultSanitizer class]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test tool result processing when sanitizer not configured]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test tool result processing when sanitizer raises an exception]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test tool-specific configuration overrides]] - rationale - gateway/tests/test_tool_result_pii.py
- [[TestMiddlewareIntegration]] - code - gateway/tests/test_tool_result_pii.py
- [[TestRealWorldScenarios]] - code - gateway/tests/test_tool_result_pii.py
- [[TestToolResultPIIConfig]] - code - gateway/tests/test_tool_result_pii.py
- [[TestToolResultSanitizer]] - code - gateway/tests/test_tool_result_pii.py
- [[Tests for Tool Result PII Sanitization Comprehensive tests for the tool result…]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Tool Result PII Sanitizer Wraps the existing PIISanitizer for tool-result-…]] - rationale - gateway/security/tool_result_sanitizer.py
- [[Tool result PII configuration for tests]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Tool result PII sanitizer with per-tool configuration]] - rationale - gateway/security/tool_result_sanitizer.py
- [[Tool result sanitizer instance for tests]] - rationale - gateway/tests/test_tool_result_pii.py
- [[ToolResultPIIConfig]] - code - gateway/security/tool_result_sanitizer.py
- [[ToolResultSanitizer]] - code - gateway/security/tool_result_sanitizer.py
- [[Track every MiddlewareManager instantiated in this class and close its sqlite-…]] - rationale - gateway/tests/test_tool_result_pii.py
- [[User's decision on a pending approval request]] - rationale - gateway/ingest_api/models.py
- [[Write file content to an allowlisted SSH host via structured transport. Unlike…]] - rationale - gateway/ingest_api/main.py
- [[_analyze_and_anonymize()]] - code - gateway/ingest_api/sanitizer.py
- [[asyncio_46]] - code
- [[fixture_80]] - code
- [[ingest_apimodels.py]] - code - gateway/ingest_api/models.py
- [[ssh_write_file()]] - code - gateway/ingest_api/main.py
- [[test_approval_decision_valid()]] - code - gateway/tests/test_main_simple.py
- [[test_tool_result_pii.py]] - code - gateway/tests/test_tool_result_pii.py
- [[tool_result_sanitizer.py]] - code - gateway/security/tool_result_sanitizer.py
- [[tracker()]] - code - gateway/tests/test_tool_result_pii.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ingest_api/modelspy
SORT file.name ASC
```

## Connections to other communities
- 36 edges to [[_COMMUNITY_PromptGuard]]
- 11 edges to [[_COMMUNITY_MiddlewareManager]]
- 11 edges to [[_COMMUNITY_ForwardRequest]]
- 10 edges to [[_COMMUNITY_ingest_apimain.py]]
- 7 edges to [[_COMMUNITY_make_event]]
- 7 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 6 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 6 edges to [[_COMMUNITY_AgentTarget]]
- 5 edges to [[_COMMUNITY_AsyncMock]]
- 5 edges to [[_COMMUNITY_ApprovalRequest]]
- 4 edges to [[_COMMUNITY_test_main_simple.py]]
- 4 edges to [[_COMMUNITY_middleware.py]]
- 2 edges to [[_COMMUNITY_StatusResponse]]
- 2 edges to [[_COMMUNITY_test_mfa_guard.py]]
- 1 edge to [[_COMMUNITY_SSHProxy]]
- 1 edge to [[_COMMUNITY_test_forward_stream.py]]
- 1 edge to [[_COMMUNITY_management.py]]
- 1 edge to [[_COMMUNITY_EdgeStore]]
- 1 edge to [[_COMMUNITY_test_approval_store.py]]
- 1 edge to [[_COMMUNITY_test_security.py]]

## Top bridge nodes
- [[ingest_apimodels.py]] - degree 45, connects to 15 communities
- [[BaseModel_8]] - degree 17, connects to 6 communities
- [[ToolResultPIIConfig]] - degree 21, connects to 4 communities
- [[test_tool_result_pii.py]] - degree 18, connects to 4 communities
- [[ToolResultSanitizer]] - degree 21, connects to 3 communities
