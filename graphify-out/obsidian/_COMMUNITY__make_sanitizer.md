---
type: community
members: 84
---

# _make_sanitizer

**Members:** 84 nodes

## Members
- [[dot-test_agent_failed_timeout_error_is_sanitized()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_collaborator_access_not_configured_user_id_leakage_is_redacted_form()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_collaborator_agent_failed_prefix_is_normalized_form()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_collaborator_egress_approval_banner_is_redacted_json()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_collaborator_empty_text_with_content_payload_is_normalized_json()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_collaborator_form_empty_text_with_message_payload_is_normalized()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_collaborator_form_high_risk_leakage_text_is_normalized()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_collaborator_html_code_markup_is_stripped_and_parse_mode_removed()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_collaborator_llm_timeout_error_is_normalized_to_protected_unavailable_form()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_collaborator_not_authorized_command_text_is_normalized_form()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_collaborator_not_authorized_command_text_is_normalized_json()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_collaborator_security_monitoring_threshold_notice_is_normalized_json()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_form_outbound_fails_closed_for_non_owner()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_form_outbound_overlength_blocked_for_non_owner()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_generic_sessions_spawn_json_is_rewritten()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_healthcheck_sandbox_message_without_skill_md_is_not_rewritten_for_form_content()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_healthcheck_skill_error_is_rewritten_for_json_caption_field()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_healthcheck_skill_error_is_rewritten_for_json_content_field()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_healthcheck_skill_error_is_rewritten_for_json_message_field()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_healthcheck_skill_message_without_sandbox_is_not_rewritten_for_form_message()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_healthcheck_skill_sandbox_error_is_rewritten()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_json_without_content_type_empty_text_with_content_is_still_filtered()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_long_outbound_message_blocked_for_non_owner()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_memory_error_without_error_keyword_is_not_rewritten_for_json_message_field()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_memory_provider_error_hyphen_variant_is_rewritten()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_memory_provider_error_hyphen_variant_is_rewritten_for_form_payload()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_memory_provider_error_is_rewritten_to_generic_runtime_guidance()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_memory_provider_error_slash_variant_is_rewritten_for_form_payload()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_memory_provider_error_underscore_variant_is_rewritten()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_memory_provider_error_variant_is_rewritten_generic()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_memory_provider_guidance_phrase_is_rewritten_generic()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_no_reply_tool_token_is_rewritten_to_wait_message()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_pipeline_receives_trust_level()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_plain_no_reply_token_for_collaborator_gets_protected_notice()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_plain_no_reply_token_with_punctuation_is_rewritten()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_raw_web_fetch_json_non_http_scheme_does_not_queue_approval()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_raw_web_fetch_json_userinfo_url_does_not_queue_approval()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_skill_sandbox_message_without_healthcheck_is_not_rewritten_for_form_caption()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_urlencoded_plain_no_reply_is_still_filtered()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Agent timeout prefix variants should also map to retry guidance.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Collaborator auth-denial command text should map to protected scope notice.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Collaborator form payload with raw toolfile leakage markers should be blocked.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Collaborator outbound HTML codepre markup should be stripped to plain text.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Collaborator plain NO_REPLY should become protected unavailable notice.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Collaborators should not receive internal egress approval banners.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Create a PIISanitizer with default enforce config.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Embeddingprovider errors without explicit memory command context should be…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Empty text field must not bypass filtering when content contains tool payload.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Form caption should keep non-healthcheck SKILL.md sandbox text unchanged.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Form content should keep healthcheck sandbox text unchanged when SKILL.md…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Form message should keep healthcheck SKILL.md text unchanged when sandbox hint…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Form payload agent-failed prefix should normalize to protected unavailable…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Form payload auth-denial command text should map to protected scope notice.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Form payload empty text should not shadow message filtering.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Form payload plain NO_REPLY should map to deterministic wait guidance.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Form payload timeout rewrites should also map to protected unavailable notice…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Form payload user-id enrollment leakage should also be blocked.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Generic session spawn JSON should be rewritten, not shown raw.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Healthcheck SKILL.md sandbox errors should be rewritten to local-healthcheck…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Healthcheck SKILL.md sandbox errors should rewrite when payload uses caption…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Healthcheck SKILL.md sandbox errors should rewrite when payload uses message…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Healthcheck sandbox SKILL.md errors should rewrite when payload uses content…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Hyphen-separated embedding-provider wording should rewrite for form payloads.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Hyphenated embedding-provider wording should still trigger rewrite.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[If the pipeline crashes on a form payload, non-owner messages must be blocked.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[JSON message field with embeddingprovider hints but no error keyword should…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Memory guidance mentioning agents.defaults.memorySearch.provider should…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Messages above hard size cap should be blocked to prevent split bypass.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Missing content-type + empty text must not bypass content filtering (json path).]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[NO_REPLY tool JSON should be converted into a user-safe wait message.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[NO_REPLY wrapped with punctuation should still be normalized.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Non-http schemes should never queue web-fetch approvals.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Over-length form messages to non-owners must be blocked like JSON ones.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Proxy should pass ownernon-owner trust level into outbound pipeline.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Slash-separated embeddingprovider wording should rewrite for form payloads.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Threshold status disclosures should normalize to collaborator policy-block…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[URLs with credentials should not be queued for web-fetch approvals.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Underscore-delimited embedding_provider wording should still trigger rewrite.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Variant wording should still map to generic runtime guidance by default.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[_make_sanitizer()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[check_async()_59]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[check_async()_60]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[process_outbound()_15]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[process_outbound()_16]] - code - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_make_sanitizer
SORT file.name ASC
```

## Connections to other communities
- 84 edges to [[_COMMUNITY_TestOutboundPipelineIntegration]]
- 79 edges to [[_COMMUNITY_asyncio_11]]
- 12 edges to [[_COMMUNITY__mock_forward]]
- 9 edges to [[_COMMUNITY__make_multipart_body]]
- 7 edges to [[_COMMUNITY_TestOutboundScanUnification]]
- 6 edges to [[_COMMUNITY_test_telegram_proxy_outbound.py]]
- 5 edges to [[_COMMUNITY_TestWebSearchLog]]
- 4 edges to [[_COMMUNITY_TestParseModeStrippedAfterPIIRedaction]]
- 3 edges to [[_COMMUNITY_TestReplayBufferOffsetParsing]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_PIISanitizer]]
- 1 edge to [[_COMMUNITY_TestTelegram400Retry]]
- 1 edge to [[_COMMUNITY_dot-test_outbound_owner_exempt_from_fail_closed]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_ip_host_does_not_queue_approval]]
- 1 edge to [[_COMMUNITY_dot-test_info_filter_redaction_escalates_to_block_for_non_owner]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_url_with_html_entity_domain_still_queues_approval]]
- 1 edge to [[_COMMUNITY_dot-test_form_outbound_pipeline_sanitized_text_applied]]
- 1 edge to [[_COMMUNITY_dot-test_form_outbound_pipeline_block_non_owner]]
- 1 edge to [[_COMMUNITY_dot-test_embedded_web_fetch_json_queues_approval_when_available]]
- 1 edge to [[_COMMUNITY_dot-test_form_outbound_owner_exempt_from_fail_closed]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_queues_egress_approval_when_available]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_approval_cooldown_is_scheme_port_scoped]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_approval_normalizes_leading_dot_domain]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_approval_strips_trailing_punctuation]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_explicit_md_tld_domain_still_queues_approval]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_url_with_trailing_backtick_still_queues_approval]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_non_standard_port_does_not_queue_approval]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_internal_suffix_domain_does_not_queue_approval]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_overlong_fqdn_does_not_queue_approval]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_scheme_relative_url_queues_https_approval]]
- 1 edge to [[_COMMUNITY_dot-test_memory_error_without_embedding_provider_hint_is_not_rewritten_for_form_payload]]
- 1 edge to [[_COMMUNITY_dot-test_json_without_content_type_empty_text_with_message_is_still_filtered]]
- 1 edge to [[_COMMUNITY_dot-test_html_parse_mode_preserved_without_redaction_placeholders]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_invalid_host_does_not_queue_approval]]
- 1 edge to [[_COMMUNITY_dot-test_long_outbound_message_quarantined]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_url_with_control_character_does_not_queue_approval]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_url_with_backslashes_does_not_queue_approval]]
- 1 edge to [[_COMMUNITY_dot-test_memory_provider_error_with_explicit_memory_command_keeps_memory_guidance]]
- 1 edge to [[_COMMUNITY_dot-test_outbound_fails_closed_for_non_owner]]
- 1 edge to [[_COMMUNITY_dot-test_form_outbound_pipeline_called_when_available]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_malformed_hyphen_domain_does_not_queue_approval]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_domain_with_invalid_chars_does_not_queue_approval]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_url_with_trailing_quote_still_queues_approval]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_url_with_percent_encoded_control_does_not_queue_approval]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_url_with_whitespace_queues_approval_using_first_token]]
- 1 edge to [[_COMMUNITY_dot-test_raw_web_fetch_json_overlong_url_does_not_queue_approval]]
- 1 edge to [[_COMMUNITY_dot-test_outbound_pipeline_called_when_available]]
- 1 edge to [[_COMMUNITY_dot-test_collaborator_form_caption_tool_payload_is_normalized]]
- 1 edge to [[_COMMUNITY_dot-test_collaborator_form_empty_text_with_content_payload_is_normalized]]
- 1 edge to [[_COMMUNITY_dot-test_collaborator_pairing_code_leakage_is_redacted_form]]
- 1 edge to [[_COMMUNITY_dot-test_memory_provider_error_variant_is_rewritten_for_form_payload]]
- 1 edge to [[_COMMUNITY_dot-test_memory_error_without_embedding_provider_hint_is_not_rewritten]]
- 1 edge to [[_COMMUNITY_dot-test_ollama_auth_required_error_is_sanitized]]
- 1 edge to [[_COMMUNITY_dot-test_json_without_content_type_empty_text_with_caption_is_still_filtered]]
- 1 edge to [[_COMMUNITY_dot-test_raw_tool_call_json_never_leaks]]
- 1 edge to [[_COMMUNITY_dot-test_urlencoded_collaborator_no_reply_gets_protected_notice]]

## Top bridge nodes
- [[_make_sanitizer()]] - degree 218, connects to 56 communities
- [[dot-test_form_outbound_fails_closed_for_non_owner()]] - degree 5, connects to 2 communities
- [[dot-test_pipeline_receives_trust_level()]] - degree 5, connects to 2 communities
- [[dot-test_raw_web_fetch_json_non_http_scheme_does_not_queue_approval()]] - degree 5, connects to 2 communities
- [[dot-test_raw_web_fetch_json_userinfo_url_does_not_queue_approval()]] - degree 5, connects to 2 communities
