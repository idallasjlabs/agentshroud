---
type: community
members: 89
---

# ForwardRequest

**Members:** 89 nodes

## Members
- [[dot-body_not_empty()]] - code - gateway/ingest_api/models.py
- [[dot-content_not_empty()]] - code - gateway/ingest_api/models.py
- [[dot-path_not_empty()]] - code - gateway/ingest_api/models.py
- [[dot-subject_not_empty()]] - code - gateway/ingest_api/models.py
- [[dot-validate_base64()]] - code - gateway/ingest_api/models.py
- [[dot-validate_source()]] - code - gateway/ingest_api/models.py
- [[An empty share-sheet payload is rejected before it reaches the pipeline.]] - rationale - gateway/tests/test_security.py
- [[AuthRequired_3]] - code
- [[BaseModel_3]] - code
- [[Email send gateway (P3 channel ownership). The bot submits email send requests…]] - rationale - gateway/ingest_api/routes/forward.py
- [[EmailSendRequest]] - code - gateway/ingest_api/models.py
- [[Every content_type an iOS Shortcut can emit is accepted with source=shortcut. -…]] - rationale - gateway/tests/test_security.py
- [[Everything the post-routing forwarding steps (blocking or streaming) need, once…]] - rationale - gateway/ingest_api/routes/forward.py
- [[ForwardRequest]] - code - gateway/ingest_api/models.py
- [[Main ingest endpoint Receives data from iOS Shortcuts, browser extension, or…]] - rationale - gateway/ingest_api/routes/forward.py
- [[OwnerEmailRequest]] - code - gateway/ingest_api/routes/forward.py
- [[Request_3]] - code
- [[Request to forward content through the gateway Received from iOS Shortcuts,…]] - rationale - gateway/ingest_api/models.py
- [[Request to send an email through the gateway (P3 channel ownership). The bot…]] - rationale - gateway/ingest_api/models.py
- [[Request to write file content to an allowlisted SSH host. Unlike…]] - rationale - gateway/ingest_api/models.py
- [[Return True if the email address is on the pre-approved recipient list.]] - rationale - gateway/ingest_api/routes/forward.py
- [[SSHWriteFileRequest]] - code - gateway/ingest_api/models.py
- [[Security and edge case tests for AgentShroud Gateway]] - rationale - gateway/tests/test_security.py
- [[Send an email to the owner without exposing the recipient address in the…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Streaming variant of forward for OpenAI-compat agents (Hermes). Same inbound…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Target resolution + P1 middleware + inbound security pipeline — shared by the…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Telegram inbound webhook (P3 channel ownership). All Telegram messages…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Test PII detection with special characters nearby]] - rationale - gateway/tests/test_security.py
- [[Test all valid sources are accepted]] - rationale - gateway/tests/test_security.py
- [[Test content with Unicode characters]] - rationale - gateway/tests/test_security.py
- [[Test content with multiple instances of same PII type]] - rationale - gateway/tests/test_security.py
- [[Test handling of extremely long content (10MB)]] - rationale - gateway/tests/test_security.py
- [[Test handling of malformed metadata]] - rationale - gateway/tests/test_security.py
- [[Test handling of null bytes (potential injection attack)]] - rationale - gateway/tests/test_security.py
- [[Test handling of very large content (1MB+)]] - rationale - gateway/tests/test_security.py
- [[Test overlapping or nested PII patterns]] - rationale - gateway/tests/test_security.py
- [[Test rate limiting behavior]] - rationale - gateway/tests/test_security.py
- [[Test that SQL injection is prevented]] - rationale - gateway/tests/test_security.py
- [[Test that XSS payloads are safely stored]] - rationale - gateway/tests/test_security.py
- [[Test that common false positives are handled]] - rationale - gateway/tests/test_security.py
- [[Test that empty content is rejected]] - rationale - gateway/tests/test_security.py
- [[Test that invalid source is rejected]] - rationale - gateway/tests/test_security.py
- [[Test that token verification uses constant-time comparison]] - rationale - gateway/tests/test_auth.py
- [[Test token verification with invalid token]] - rationale - gateway/tests/test_auth.py
- [[Test token verification with valid token]] - rationale - gateway/tests/test_auth.py
- [[The iOSmacOS Shortcuts source value ('shortcut') is on the allowlist.]] - rationale - gateway/tests/test_security.py
- [[Verify authentication doesn't leak timing information]] - rationale - gateway/tests/test_security.py
- [[Verify token comparison is constant-time]] - rationale - gateway/tests/test_security.py
- [[Verify token using constant-time comparison Uses hmac.compare_digest to prevent…]] - rationale - gateway/ingest_api/auth.py
- [[_InboundResult]] - code - gateway/ingest_api/routes/forward.py
- [[_is_email_recipient_allowed()]] - code - gateway/ingest_api/routes/forward.py
- [[_process_inbound()]] - code - gateway/ingest_api/routes/forward.py
- [[asyncio_17]] - code
- [[auth_check()]] - code - gateway/ingest_api/auth.py
- [[content_type is a closed Literal set; a shortcut cannot invent new types.]] - rationale - gateway/tests/test_security.py
- [[email_send()]] - code - gateway/ingest_api/routes/forward.py
- [[email_send_owner()]] - code - gateway/ingest_api/routes/forward.py
- [[field_validator_1]] - code
- [[forward_content()]] - code - gateway/ingest_api/routes/forward.py
- [[forward_content_stream()]] - code - gateway/ingest_api/routes/forward.py
- [[parametrize_5]] - code
- [[post_2]] - code
- [[telegram_webhook()]] - code - gateway/ingest_api/routes/forward.py
- [[test_constant_time_comparison()]] - code - gateway/tests/test_security.py
- [[test_empty_content_rejection()]] - code - gateway/tests/test_security.py
- [[test_extremely_long_content()]] - code - gateway/tests/test_security.py
- [[test_false_positive_patterns()]] - code - gateway/tests/test_security.py
- [[test_invalid_source_rejection()]] - code - gateway/tests/test_security.py
- [[test_malformed_json_metadata()]] - code - gateway/tests/test_security.py
- [[test_multiple_same_type_pii()]] - code - gateway/tests/test_security.py
- [[test_nested_pii_patterns()]] - code - gateway/tests/test_security.py
- [[test_null_bytes_in_content()]] - code - gateway/tests/test_security.py
- [[test_rate_limiter()]] - code - gateway/tests/test_security.py
- [[test_security.py]] - code - gateway/tests/test_security.py
- [[test_shortcut_content_types_accepted()]] - code - gateway/tests/test_security.py
- [[test_shortcut_empty_content_rejected()]] - code - gateway/tests/test_security.py
- [[test_shortcut_rejects_unknown_content_type()]] - code - gateway/tests/test_security.py
- [[test_shortcut_source_accepted()]] - code - gateway/tests/test_security.py
- [[test_special_characters_in_pii()]] - code - gateway/tests/test_security.py
- [[test_sql_injection_attempt()]] - code - gateway/tests/test_security.py
- [[test_timing_attack_resistance()]] - code - gateway/tests/test_security.py
- [[test_unicode_content()]] - code - gateway/tests/test_security.py
- [[test_valid_sources()]] - code - gateway/tests/test_security.py
- [[test_verify_token_constant_time()]] - code - gateway/tests/test_auth.py
- [[test_verify_token_invalid()]] - code - gateway/tests/test_auth.py
- [[test_verify_token_valid()]] - code - gateway/tests/test_auth.py
- [[test_very_large_content()]] - code - gateway/tests/test_security.py
- [[test_xss_attempt()]] - code - gateway/tests/test_security.py
- [[verify_token()]] - code - gateway/ingest_api/auth.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ForwardRequest
SORT file.name ASC
```

## Connections to other communities
- 21 edges to [[_COMMUNITY_ingest_apimain.py]]
- 12 edges to [[_COMMUNITY_AgentTarget]]
- 6 edges to [[_COMMUNITY_test_forward_stream.py]]
- 6 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 4 edges to [[_COMMUNITY_BaseModel]]
- 4 edges to [[_COMMUNITY_TestConfigValidation]]
- 4 edges to [[_COMMUNITY_test_main_simple.py]]
- 2 edges to [[_COMMUNITY_RateLimiter]]
- 1 edge to [[_COMMUNITY_UserSessionManager]]
- 1 edge to [[_COMMUNITY_test_config_validation.py]]
- 1 edge to [[_COMMUNITY_test_security_integration.py]]
- 1 edge to [[_COMMUNITY_ApprovalRequest]]
- 1 edge to [[_COMMUNITY_RBACConfig]]
- 1 edge to [[_COMMUNITY_test_web_api_coverage.py]]
- 1 edge to [[_COMMUNITY_api.py]]
- 1 edge to [[_COMMUNITY__get_gmail_app_password]]
- 1 edge to [[_COMMUNITY_make_event]]
- 1 edge to [[_COMMUNITY_test_anthropic_openai_translator.py]]

## Top bridge nodes
- [[ForwardRequest]] - degree 42, connects to 9 communities
- [[email_send()]] - degree 11, connects to 4 communities
- [[forward_content()]] - degree 10, connects to 4 communities
- [[test_security.py]] - degree 27, connects to 3 communities
- [[verify_token()]] - degree 12, connects to 3 communities
