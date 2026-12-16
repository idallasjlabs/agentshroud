---
type: community
members: 39
---

# MiddlewareResult

**Members:** 39 nodes

## Members
- [[dot-test_defaults()_2]] - code - gateway/tests/test_middleware_coverage.py
- [[dot-test_denied_with_reason()]] - code - gateway/tests/test_middleware_coverage.py
- [[dot-test_empty_tool_calls_not_a_tool_call()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[dot-test_empty_tool_results_not_a_tool_call()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[dot-test_non_owner_cross_path_plain_message_still_blocked()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[dot-test_owner_message_mentioning_other_users_file_not_blocked()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[dot-test_owner_plain_message_with_path_not_blocked()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[dot-test_plain_chat_not_a_tool_call()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[dot-test_plain_message_mentioning_config_yaml_not_blocked()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[dot-test_plain_message_mentioning_etc_passwd_not_blocked()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[dot-test_plain_message_mentioning_memory_not_blocked()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[dot-test_tool_call_with_unauthorized_path_still_blocked()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[dot-test_tool_calls_key_detected()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[dot-test_tool_results_key_detected()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[dot-test_type_field_message_not_tool_call()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[dot-test_type_field_tool_call()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[FileSandbox must NOT block plain chat messages that mention file-like words.]] - rationale - gateway/tests/test_file_sandbox_message_gate.py
- [[MiddlewareManager with real session_manager, all other deps mocked. Uses…]] - rationale - gateway/tests/test_file_sandbox_message_gate.py
- [[MiddlewareResult]] - code - gateway/ingest_api/middleware.py
- [[Owner (8096968754) must not be blocked by content-pattern scanning. They should…]] - rationale - gateway/tests/test_file_sandbox_message_gate.py
- [[Result from middleware processing.]] - rationale - gateway/ingest_api/middleware.py
- [[TDD — FileSandbox message-gating and owner bypass. Root cause of the BLOCKED BY…]] - rationale - gateway/tests/test_file_sandbox_message_gate.py
- [[TestFileSandboxSkippedForPlainMessages]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[TestIsToolCallRequest]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[TestMiddlewareResult]] - code - gateway/tests/test_middleware_coverage.py
- [[TestOwnerBypassContentPatternChecks]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[Unit tests for the _is_tool_call_request helper (TDD RED phase).]] - rationale - gateway/tests/test_file_sandbox_message_gate.py
- [[_plain_msg()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[_tool_call_msg()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[_tool_result_msg()]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[asyncio_48]] - code
- [[fixture_82]] - code
- [[manager()_2]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[process_request()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[process_request()_1]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[process_request()_2]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[session_manager()_1]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[temp_workspace()_1]] - code - gateway/tests/test_file_sandbox_message_gate.py
- [[test_file_sandbox_message_gate.py]] - code - gateway/tests/test_file_sandbox_message_gate.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/MiddlewareResult
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_MiddlewareManager]]
- 4 edges to [[_COMMUNITY_TestFullAccessMiddlewareBypass]]
- 3 edges to [[_COMMUNITY_UserSessionManager]]
- 2 edges to [[_COMMUNITY_TestForwardEndpoint]]
- 2 edges to [[_COMMUNITY__req]]
- 2 edges to [[_COMMUNITY_middleware.py]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_test_telegram_proxy_inbound.py]]

## Top bridge nodes
- [[MiddlewareResult]] - degree 20, connects to 7 communities
- [[test_file_sandbox_message_gate.py]] - degree 15, connects to 3 communities
- [[TestMiddlewareResult]] - degree 4, connects to 1 community
- [[manager()_2]] - degree 4, connects to 1 community
- [[session_manager()_1]] - degree 3, connects to 1 community
