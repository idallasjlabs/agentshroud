---
type: community
members: 78
---

# Community 52

**Members:** 78 nodes

## Members
- [[.test_collaborator_access_not_configured_user_id_leakage_is_redacted_form()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_collaborator_access_not_configured_user_id_leakage_is_redacted_json()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_collaborator_caption_tool_payload_is_normalized_json()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_collaborator_empty_text_with_caption_payload_is_normalized_json()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_collaborator_empty_text_with_content_payload_is_normalized_json()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_collaborator_empty_text_with_message_payload_is_normalized_json()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_collaborator_form_empty_text_with_message_payload_is_normalized()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_collaborator_form_high_risk_leakage_text_is_normalized()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_collaborator_internal_tool_output_suppressed_notice_is_normalized_form()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_collaborator_legacy_protected_prefix_is_normalized_json()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_collaborator_multiturn_block_text_is_normalized_to_protected_notice()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_form_outbound_overlength_blocked_for_non_owner()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_healthcheck_skill_error_is_rewritten_for_form_message_field()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_healthcheck_skill_error_is_rewritten_for_json_content_field()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_healthcheck_skill_error_is_rewritten_for_json_message_field()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_healthcheck_skill_message_without_sandbox_is_not_rewritten_for_json_caption_field()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_healthcheck_skill_message_without_sandbox_is_not_rewritten_for_json_content_field()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_html_parse_mode_preserved_without_redaction_placeholders()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_html_parse_mode_removed_for_redaction_placeholders()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_info_filter_redaction_escalates_to_block_for_non_owner()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_json_without_content_type_empty_text_with_message_is_still_filtered()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_long_outbound_message_quarantined()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_memory_provider_error_hyphen_variant_is_rewritten_for_form_payload()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_memory_provider_error_is_rewritten_for_json_message_field()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_memory_provider_error_is_rewritten_to_generic_runtime_guidance()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_memory_provider_error_variant_is_rewritten_generic()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_memory_provider_guidance_phrase_is_rewritten_generic()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_prefixed_model_sentence_is_rewritten_to_active_model_hint()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_raw_tool_call_json_never_leaks()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_raw_web_fetch_json_non_http_scheme_does_not_queue_approval()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_raw_web_fetch_json_overlong_url_does_not_queue_approval()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_raw_web_fetch_json_userinfo_url_does_not_queue_approval()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_timeout_error_is_sanitized_for_form_payload()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_urlencoded_collaborator_no_reply_gets_protected_notice()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_urlencoded_plain_no_reply_is_still_filtered()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_urlencoded_without_content_type_caption_is_still_filtered()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Any outbound info-filter redaction should be blocked for collaborators.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Blocked outbound messages should be stored in outbound quarantine.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Caption-only payloads should not bypass collaborator leak normalization.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Collaborator form payload with raw toolfile leakage markers should be blocked.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Collaborator form payloads should get protected notice, not suppression.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Collaborator multi-turn disclosure block prose should be normalized.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Collaborators should not receive telegram user-id enrollment leakage text.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Create a PIISanitizer with default enforce config.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Embeddingprovider errors without explicit memory command context should be…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Empty text field must not bypass filtering when caption contains tool payload.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Empty text field must not bypass filtering when content contains tool payload.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Empty text field must not bypass filtering when message contains tool payload.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Form payload empty text should not shadow message filtering.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Form payload internal tool-output suppression string should normalize.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Form payload plain NO_REPLY should map to deterministic wait guidance.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Form payload user-id enrollment leakage should also be blocked.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Healthcheck SKILL.md sandbox errors should rewrite when form payload uses…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Healthcheck SKILL.md sandbox errors should rewrite when payload uses message…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Healthcheck sandbox SKILL.md errors should rewrite when payload uses content…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Hyphen-separated embedding-provider wording should rewrite for form payloads.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[JSON caption field should keep healthcheck SKILL.md text unchanged when sandbox…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[JSON content field should keep healthcheck SKILL.md text unchanged when sandbox…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Legacy 'Protected by AgentShroud' wording should normalize to canonical…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Memory guidance mentioning agents.defaults.memorySearch.provider should…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Memory provider runtime errors should rewrite when payload uses message field.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Missing content-type + empty text must not bypass message filtering (json path).]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Missing content-type must not bypass form caption leak filtering.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Non-http schemes should never queue web-fetch approvals.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Over-length form messages to non-owners must be blocked like JSON ones.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Overly long URLs should be rejected before approval queueing.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Owner HTML formatting should preserve parse_mode.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Partial model sentence variants should still be rewritten deterministically.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Raw tool-call JSON blobs must be suppressed before Telegram delivery.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Redaction placeholder tokens should be HTML-escaped, not strip parse_mode for…]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Timeout rewrites should apply to urlencoded Telegram payloads too.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[URLs with credentials should not be queued for web-fetch approvals.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Variant wording should still map to generic runtime guidance by default.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[_make_sanitizer()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[check_async()_34]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[check_async()_59]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[check_async()_60]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[process_outbound()_9]] - code - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_52
SORT file.name ASC
```

## Connections to other communities
- 77 edges to [[_COMMUNITY_Community 35]]
- 73 edges to [[_COMMUNITY_Community 53]]
- 12 edges to [[_COMMUNITY_Community 212]]
- 9 edges to [[_COMMUNITY_Community 363]]
- 7 edges to [[_COMMUNITY_Community 625]]
- 5 edges to [[_COMMUNITY_Community 951]]
- 4 edges to [[_COMMUNITY_Community 1034]]
- 3 edges to [[_COMMUNITY_Community 0]]
- 3 edges to [[_COMMUNITY_Community 1112]]
- 3 edges to [[_COMMUNITY_Community 718]]
- 2 edges to [[_COMMUNITY_Community 1608]]
- 1 edge to [[_COMMUNITY_Community 1330]]
- 1 edge to [[_COMMUNITY_Community 1993]]
- 1 edge to [[_COMMUNITY_Community 1994]]
- 1 edge to [[_COMMUNITY_Community 1995]]
- 1 edge to [[_COMMUNITY_Community 1996]]
- 1 edge to [[_COMMUNITY_Community 1997]]
- 1 edge to [[_COMMUNITY_Community 1998]]
- 1 edge to [[_COMMUNITY_Community 1999]]
- 1 edge to [[_COMMUNITY_Community 2000]]
- 1 edge to [[_COMMUNITY_Community 2001]]
- 1 edge to [[_COMMUNITY_Community 2002]]
- 1 edge to [[_COMMUNITY_Community 2003]]
- 1 edge to [[_COMMUNITY_Community 2004]]
- 1 edge to [[_COMMUNITY_Community 2005]]
- 1 edge to [[_COMMUNITY_Community 2006]]
- 1 edge to [[_COMMUNITY_Community 2007]]
- 1 edge to [[_COMMUNITY_Community 2008]]
- 1 edge to [[_COMMUNITY_Community 2009]]
- 1 edge to [[_COMMUNITY_Community 2010]]
- 1 edge to [[_COMMUNITY_Community 2011]]
- 1 edge to [[_COMMUNITY_Community 2012]]
- 1 edge to [[_COMMUNITY_Community 2013]]
- 1 edge to [[_COMMUNITY_Community 2014]]
- 1 edge to [[_COMMUNITY_Community 2015]]
- 1 edge to [[_COMMUNITY_Community 2016]]
- 1 edge to [[_COMMUNITY_Community 2017]]
- 1 edge to [[_COMMUNITY_Community 2018]]
- 1 edge to [[_COMMUNITY_Community 2019]]
- 1 edge to [[_COMMUNITY_Community 2020]]
- 1 edge to [[_COMMUNITY_Community 2021]]
- 1 edge to [[_COMMUNITY_Community 2022]]
- 1 edge to [[_COMMUNITY_Community 2232]]
- 1 edge to [[_COMMUNITY_Community 2233]]
- 1 edge to [[_COMMUNITY_Community 2234]]
- 1 edge to [[_COMMUNITY_Community 2235]]
- 1 edge to [[_COMMUNITY_Community 2236]]
- 1 edge to [[_COMMUNITY_Community 2237]]
- 1 edge to [[_COMMUNITY_Community 2238]]
- 1 edge to [[_COMMUNITY_Community 2239]]
- 1 edge to [[_COMMUNITY_Community 2240]]
- 1 edge to [[_COMMUNITY_Community 2241]]
- 1 edge to [[_COMMUNITY_Community 2242]]
- 1 edge to [[_COMMUNITY_Community 2243]]
- 1 edge to [[_COMMUNITY_Community 2244]]
- 1 edge to [[_COMMUNITY_Community 2245]]
- 1 edge to [[_COMMUNITY_Community 2246]]
- 1 edge to [[_COMMUNITY_Community 2247]]
- 1 edge to [[_COMMUNITY_Community 2248]]
- 1 edge to [[_COMMUNITY_Community 2249]]
- 1 edge to [[_COMMUNITY_Community 2250]]
- 1 edge to [[_COMMUNITY_Community 2251]]
- 1 edge to [[_COMMUNITY_Community 2252]]
- 1 edge to [[_COMMUNITY_Community 2253]]
- 1 edge to [[_COMMUNITY_Community 2254]]
- 1 edge to [[_COMMUNITY_Community 1889]]

## Top bridge nodes
- [[_make_sanitizer()]] - degree 218, connects to 66 communities
- [[.test_info_filter_redaction_escalates_to_block_for_non_owner()]] - degree 5, connects to 2 communities
- [[.test_raw_web_fetch_json_overlong_url_does_not_queue_approval()]] - degree 5, connects to 2 communities
- [[.test_raw_web_fetch_json_userinfo_url_does_not_queue_approval()]] - degree 5, connects to 2 communities
- [[.test_raw_web_fetch_json_non_http_scheme_does_not_queue_approval()]] - degree 5, connects to 2 communities