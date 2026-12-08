---
type: community
members: 35
---

# RedactionResult

**Members:** 35 nodes

## Members
- [[dot-_apply_enforcement()]] - code - gateway/ingest_api/sanitizer.py
- [[dot-_close_middleware_after()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-_resolve_threshold()]] - code - gateway/ingest_api/sanitizer.py
- [[dot-_sanitize_presidio()]] - code - gateway/ingest_api/sanitizer.py
- [[dot-_sanitize_regex()]] - code - gateway/ingest_api/sanitizer.py
- [[dot-sanitize()_1]] - code - gateway/ingest_api/sanitizer.py
- [[dot-test_empty_content_handling()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_icloud_contact_scanning()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_process_tool_result_no_sanitizer()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_process_tool_result_sanitizer_error()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_process_tool_result_success()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_sanitize_dict_with_pii()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_sanitize_string_with_pii()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_tool_specific_configuration()]] - code - gateway/tests/test_tool_result_pii.py
- [[Apply monitorenforce + redactblock semantics to a redaction result.]] - rationale - gateway/ingest_api/sanitizer.py
- [[Detect PII in content and apply the enforcement action Args content Text to…]] - rationale - gateway/ingest_api/sanitizer.py
- [[RedactionResult_1]] - code - gateway/ingest_api/models.py
- [[Result of PII sanitization]] - rationale - gateway/ingest_api/models.py
- [[Return the effective confidence threshold for one call (raise-only). The…]] - rationale - gateway/ingest_api/sanitizer.py
- [[Sanitize using Microsoft Presidio Wraps synchronous Presidio calls in…]] - rationale - gateway/ingest_api/sanitizer.py
- [[Sanitize using regex patterns (fallback mode) Detects - US_SSN XXX-XX-XXXX -…]] - rationale - gateway/ingest_api/sanitizer.py
- [[Test handling of empty or whitespace-only content]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test integration with MiddlewareManager]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test sanitizing dictionary content with PII]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test sanitizing string content with PII]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test scanning iCloud contact data for PII]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test successful tool result processing]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test that different tools get different PII configurations]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test tool result processing when sanitizer not configured]] - rationale - gateway/tests/test_tool_result_pii.py
- [[Test tool result processing when sanitizer raises an exception]] - rationale - gateway/tests/test_tool_result_pii.py
- [[TestMiddlewareIntegration]] - code - gateway/tests/test_tool_result_pii.py
- [[Track every MiddlewareManager instantiated in this class and close its sqlite-…]] - rationale - gateway/tests/test_tool_result_pii.py
- [[_analyze_and_anonymize()]] - code - gateway/ingest_api/sanitizer.py
- [[asyncio_60]] - code
- [[tracker()_1]] - code - gateway/tests/test_tool_result_pii.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/RedactionResult
SORT file.name ASC
```

## Connections to other communities
- 27 edges to [[_COMMUNITY_lifespan.py]]
- 9 edges to [[_COMMUNITY_AgentTarget]]
- 7 edges to [[_COMMUNITY_MiddlewareManager]]
- 4 edges to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY_dot-sanitize_tool_result]]

## Top bridge nodes
- [[RedactionResult_1]] - degree 22, connects to 3 communities
- [[TestMiddlewareIntegration]] - degree 14, connects to 3 communities
- [[dot-test_icloud_contact_scanning()]] - degree 9, connects to 3 communities
- [[dot-test_sanitize_dict_with_pii()]] - degree 6, connects to 3 communities
- [[dot-test_sanitize_string_with_pii()]] - degree 6, connects to 3 communities
