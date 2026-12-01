---
type: community
members: 114
---

# A2AProxy

**Members:** 114 nodes

## Members
- [[dot-__init__()_225]] - code - gateway/proxy/a2a_proxy.py
- [[dot-__init__()_226]] - code - gateway/proxy/a2a_proxy.py
- [[dot-__init__()_227]] - code - gateway/security/a2a_policy.py
- [[dot-__init__()_228]] - code - gateway/tests/test_a2a_proxy.py
- [[dot-__init__()_229]] - code - gateway/tests/test_a2a_proxy.py
- [[dot-__init__()_230]] - code - gateway/tests/test_a2a_proxy.py
- [[dot-__post_init__()_9]] - code - gateway/security/a2a_policy.py
- [[dot-_audit()_1]] - code - gateway/proxy/a2a_proxy.py
- [[dot-_record_trust_violation()]] - code - gateway/proxy/a2a_proxy.py
- [[dot-close()_23]] - code - gateway/proxy/a2a_proxy.py
- [[dot-extract_text_for_pii_scan()]] - code - gateway/proxy/a2a_proxy.py
- [[dot-forward()_2]] - code - gateway/proxy/a2a_proxy.py
- [[dot-forward()_3]] - code - gateway/tests/test_a2a_proxy.py
- [[dot-forward()_4]] - code - gateway/tests/test_a2a_trust_scoring.py
- [[dot-from_dict()_11]] - code - gateway/security/a2a_policy.py
- [[dot-log_event()_2]] - code - gateway/tests/test_a2a_proxy.py
- [[dot-parse_jsonrpc_request()]] - code - gateway/proxy/a2a_proxy.py
- [[dot-process_agent_card_request()]] - code - gateway/proxy/a2a_proxy.py
- [[dot-process_inbound_request()]] - code - gateway/proxy/a2a_proxy.py
- [[dot-resolve_peer_id()]] - code - gateway/proxy/a2a_proxy.py
- [[A SendMessage containing PII must have it redacted in what's forwarded to…]] - rationale - gateway/tests/test_a2a_proxy.py
- [[A filedata Part must not be silently dropped or mis-scanned as text — it's…]] - rationale - gateway/tests/test_a2a_proxy.py
- [[A freshly-constructed, un-set result must default to blocked, not allowed — a…]] - rationale - gateway/tests/test_a2a_proxy.py
- [[A message with MULTIPLE text parts must not leave a second, unredacted text…]] - rationale - gateway/tests/test_a2a_proxy.py
- [[A plain default-deny (unknownunlisted peer) is a routing decision, not…]] - rationale - gateway/tests/test_a2a_trust_scoring.py
- [[A2APolicyConfig]] - code - gateway/security/a2a_policy.py
- [[A2AProxy]] - code - gateway/proxy/a2a_proxy.py
- [[A2AProxyResult]] - code - gateway/proxy/a2a_proxy.py
- [[An unparseable request must be rejected through the same…]] - rationale - gateway/tests/test_a2a_proxy.py
- [[Any_88]] - code
- [[Any_89]] - code
- [[Declarative A2A security policy. Loaded from the ``a2a_policy`` section of…]] - rationale - gateway/security/a2a_policy.py
- [[Flatten an A2A Message's `parts` array to plain text for PII scanning. Returns…]] - rationale - gateway/proxy/a2a_proxy.py
- [[GET .well-knownagent-card.json must pass through with NO authpeer…]] - rationale - gateway/tests/test_a2a_proxy.py
- [[GET .well-knownagent-card.json — never policy-gated (the A2A spec requires…]] - rationale - gateway/proxy/a2a_proxy.py
- [[HermesA2AForwarder]] - code - gateway/proxy/a2a_proxy.py
- [[Negative control for the SSRF suite above — a genuinely public callback URL…]] - rationale - gateway/tests/test_a2a_integration.py
- [[Parse a JSON-RPC 2.0 A2A request body into methodtask_id callback_url. Raises…]] - rationale - gateway/proxy/a2a_proxy.py
- [[Parse a policy config from a plain dict (e.g. loaded from YAML)._1]] - rationale - gateway/security/a2a_policy.py
- [[ParsedA2ARequest]] - code - gateway/proxy/a2a_proxy.py
- [[Pre-1.0 peers send lowercasepath-style method names — Hermes accepts both for…]] - rationale - gateway/tests/test_a2a_proxy.py
- [[Real HTTP forwarder to Hermes's internal A2A JSON-RPC listener. Matches the…]] - rationale - gateway/proxy/a2a_proxy.py
- [[Record a typed violation against the peer's trust score for the two…]] - rationale - gateway/proxy/a2a_proxy.py
- [[Records what it was asked to forward; returns a canned response.]] - rationale - gateway/tests/test_a2a_proxy.py
- [[Resolve peer identity from the Authorization Bearer token. Never falls back to…]] - rationale - gateway/proxy/a2a_proxy.py
- [[Result of proxying a single inbound A2A request.]] - rationale - gateway/proxy/a2a_proxy.py
- [[Return a copy of raw_body with the first text Part's content replaced by the…]] - rationale - gateway/proxy/a2a_proxy.py
- [[SCRUM-129 Phase 5 — real-HTTP integration tests for the A2A governance module,…]] - rationale - gateway/tests/test_a2a_integration.py
- [[Terminates inbound A2A HTTP requests, enforces policy, forwards. Usage proxy…]] - rationale - gateway/proxy/a2a_proxy.py
- [[Tests for the A2A (Agent-to-Agent) inbound proxy interceptor (SCRUM-129).…]] - rationale - gateway/tests/test_a2a_proxy.py
- [[Token comparison must not leak timing information — same guarantee as Hermes's…]] - rationale - gateway/tests/test_a2a_proxy.py
- [[_Event]] - code - gateway/tests/test_a2a_proxy.py
- [[_StubAuditStore]] - code - gateway/tests/test_a2a_proxy.py
- [[_StubForwarder_1]] - code - gateway/tests/test_a2a_proxy.py
- [[_StubForwarder_2]] - code - gateway/tests/test_a2a_trust_scoring.py
- [[_base_policy_engine()]] - code - gateway/tests/test_a2a_proxy.py
- [[_jsonrpc()]] - code - gateway/tests/test_a2a_integration.py
- [[_jsonrpc()_1]] - code - gateway/tests/test_a2a_proxy.py
- [[_jsonrpc()_2]] - code - gateway/tests/test_a2a_trust_scoring.py
- [[_redact_message_text()]] - code - gateway/proxy/a2a_proxy.py
- [[alice legitimately creates a task; bob (a distinct, also-allowlisted peer)…]] - rationale - gateway/tests/test_a2a_integration.py
- [[asyncio_87]] - code
- [[asyncio_88]] - code
- [[asyncio_89]] - code
- [[fixture_141]] - code
- [[forwarder()_1]] - code - gateway/tests/test_a2a_proxy.py
- [[parametrize_32]] - code
- [[proxy()_3]] - code - gateway/tests/test_a2a_proxy.py
- [[test_a2a_integration.py]] - code - gateway/tests/test_a2a_integration.py
- [[test_a2a_proxy.py]] - code - gateway/tests/test_a2a_proxy.py
- [[test_adversarial_ssrf_callback_bypass_attempts_over_real_http()]] - code - gateway/tests/test_a2a_integration.py
- [[test_adversarial_task_ownership_hijack_attempt_over_real_http()]] - code - gateway/tests/test_a2a_integration.py
- [[test_agent_card_discovery_is_never_policy_gated()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_agent_card_discovery_is_still_audited()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_extract_text_concatenates_text_parts()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_extract_text_empty_message_returns_empty_string()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_extract_text_flags_binary_parts_without_scanning_them()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_extract_text_handles_missing_parts_key()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_extract_text_skips_non_dict_entries_in_parts()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_full_round_trip_allowed_request_reaches_the_peer()]] - code - gateway/tests/test_a2a_integration.py
- [[test_full_round_trip_denied_request_never_reaches_the_peer()]] - code - gateway/tests/test_a2a_integration.py
- [[test_generic_denial_does_not_record_a2a_specific_violation_types()]] - code - gateway/tests/test_a2a_trust_scoring.py
- [[test_legitimate_callback_url_is_forwarded_over_real_http()]] - code - gateway/tests/test_a2a_integration.py
- [[test_parse_jsonrpc_accepts_legacy_path_style_method_alias()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_parse_jsonrpc_extracts_callback_url_from_set_push_config()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_parse_jsonrpc_extracts_method_and_task_id_from_send_message()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_parse_jsonrpc_extracts_task_id_from_get_task()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_parse_jsonrpc_missing_method_field_raises_value_error()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_parse_jsonrpc_non_dict_body_raises_value_error()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_parse_jsonrpc_tolerates_non_dict_params()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_parse_jsonrpc_unknown_method_raises_value_error()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_process_inbound_request_allowed_peer_low_risk_forwards()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_process_inbound_request_binary_part_is_forwarded_unscanned_and_flagged()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_process_inbound_request_denial_is_also_logged_to_audit_store()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_process_inbound_request_denied_peer_never_reaches_hermes()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_process_inbound_request_high_risk_method_without_approval_queue_denied()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_process_inbound_request_logs_to_audit_store_when_configured()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_process_inbound_request_malformed_body_is_blocked()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_process_inbound_request_missing_auth_is_blocked_and_never_forwarded()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_process_inbound_request_pii_in_message_is_redacted_before_forwarding()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_process_inbound_request_task_ownership_violation_blocked()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_process_inbound_request_unknown_token_is_blocked()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_proxy_result_defaults_are_safe()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_proxy_without_trust_manager_does_not_raise()]] - code - gateway/tests/test_a2a_trust_scoring.py
- [[test_redact_message_text_clears_all_text_parts_not_just_the_first()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_resolve_peer_id_from_known_bearer_token()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_resolve_peer_id_malformed_header_returns_none()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_resolve_peer_id_missing_header_returns_none()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_resolve_peer_id_unknown_token_returns_none()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_resolve_peer_id_uses_constant_time_comparison()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_resolve_peer_id_whitespace_only_token_returns_none()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_ssrf_callback_rejection_triggers_severe_demotion()]] - code - gateway/tests/test_a2a_trust_scoring.py
- [[test_task_ownership_violation_records_a2a_violation_type()]] - code - gateway/tests/test_a2a_trust_scoring.py
- [[trust_manager is an optional dependency — a proxy built without one (e.g.…]] - rationale - gateway/tests/test_a2a_trust_scoring.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/A2AProxy
SORT file.name ASC
```

## Connections to other communities
- 42 edges to [[_COMMUNITY_A2APolicyEngine]]
- 18 edges to [[_COMMUNITY_ProgressiveTrustConfig]]
- 7 edges to [[_COMMUNITY_TestDefaultA2APolicyIsFailClosed]]
- 4 edges to [[_COMMUNITY_TrustManager]]
- 3 edges to [[_COMMUNITY_test_differential_pii_detector.py]]
- 3 edges to [[_COMMUNITY_DifferentialPIIDetector]]
- 3 edges to [[_COMMUNITY_A2APeerTestDouble]]
- 1 edge to [[_COMMUNITY_test_module_stats.py]]
- 1 edge to [[_COMMUNITY_PromptGuard]]

## Top bridge nodes
- [[test_a2a_integration.py]] - degree 20, connects to 5 communities
- [[test_a2a_proxy.py]] - degree 51, connects to 4 communities
- [[A2APolicyConfig]] - degree 29, connects to 3 communities
- [[test_generic_denial_does_not_record_a2a_specific_violation_types()]] - degree 10, connects to 3 communities
- [[test_ssrf_callback_rejection_triggers_severe_demotion()]] - degree 9, connects to 3 communities
