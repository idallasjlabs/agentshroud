---
type: community
members: 83
---

# ForwardRequest

**Members:** 83 nodes

## Members
- [[dot-__init__()_118]] - code - gateway/tests/test_forward_routing.py
- [[dot-_post()]] - code - gateway/tests/test_forward_routing.py
- [[dot-_run_forward()]] - code - gateway/tests/test_forward_routing.py
- [[dot-body_not_empty()]] - code - gateway/ingest_api/models.py
- [[dot-content_not_empty()]] - code - gateway/ingest_api/models.py
- [[dot-path_not_empty()]] - code - gateway/ingest_api/models.py
- [[dot-process_inbound()_5]] - code - gateway/tests/test_forward_routing.py
- [[dot-process_inbound()_6]] - code - gateway/tests/test_forward_routing.py
- [[dot-process_outbound()_3]] - code - gateway/tests/test_forward_routing.py
- [[dot-process_outbound()_4]] - code - gateway/tests/test_forward_routing.py
- [[dot-subject_not_empty()]] - code - gateway/ingest_api/models.py
- [[dot-test_agent_id_propagated_for_hermes()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_agent_id_propagated_for_openclaw()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_blocked_outbound_replaced_with_policy_notice()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_body_owner_id_with_matching_trusted_header_is_honored()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_body_owner_id_without_trusted_header_is_stripped()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_default_not_used_in_pipeline()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_forward_passes_user_id_in_metadata_to_process_inbound()]] - code - gateway/tests/test_forward_routing.py
- [[dot-test_non_owner_body_user_id_passes_through()]] - code - gateway/tests/test_forward_routing.py
- [[dot-validate_base64()]] - code - gateway/ingest_api/models.py
- [[dot-validate_source()]] - code - gateway/ingest_api/models.py
- [[A non-owner user_id is not a spoof risk and must pass through unchanged (it…]] - rationale - gateway/tests/test_forward_routing.py
- [[Auth dependency that uses the app state config._2]] - rationale - gateway/ingest_api/routes/forward.py
- [[AuthRequired_3]] - code
- [[BaseModel_9]] - code
- [[Build a minimal mock app_state that returns a target with the given bot name.]] - rationale - gateway/tests/test_forward_routing.py
- [[Email send gateway (P3 channel ownership). The bot submits email send requests…]] - rationale - gateway/ingest_api/routes/forward.py
- [[EmailSendRequest]] - code - gateway/ingest_api/models.py
- [[Everything the post-routing forwarding steps (blocking or streaming) need, once…]] - rationale - gateway/ingest_api/routes/forward.py
- [[ForwardRequest]] - code - gateway/ingest_api/models.py
- [[Inbound passes; outbound returns blocked=True with the original text intact.]] - rationale - gateway/tests/test_forward_routing.py
- [[Legitimate voice-gateway path owner ID in body + matching trusted header must…]] - rationale - gateway/tests/test_forward_routing.py
- [[Main ingest endpoint Receives data from iOS Shortcuts, browser extension, or…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Message forwarding routes. Core message forwarding endpoints -…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Minimal pipeline mock that records which agent_id it was called with.]] - rationale - gateway/tests/test_forward_routing.py
- [[Owner ID claimed in the body with NO trusted header must not reach the pipeline…]] - rationale - gateway/tests/test_forward_routing.py
- [[OwnerEmailRequest]] - code - gateway/ingest_api/routes/forward.py
- [[Pipeline receives 'hermes' as agent_id when routed to hermes.]] - rationale - gateway/tests/test_forward_routing.py
- [[Pipeline receives 'openclaw' as agent_id when routed to openclaw.]] - rationale - gateway/tests/test_forward_routing.py
- [[Regression 'default' must never appear in agent_id when a named target is…]] - rationale - gateway/tests/test_forward_routing.py
- [[Regression forward returned out_result.sanitized_message without checking…]] - rationale - gateway/tests/test_forward_routing.py
- [[Request_7]] - code
- [[Request to forward content through the gateway Received from iOS Shortcuts,…]] - rationale - gateway/ingest_api/models.py
- [[Request to send an email through the gateway (P3 channel ownership). The bot…]] - rationale - gateway/ingest_api/models.py
- [[Return True if the email address is on the pre-approved recipient list.]] - rationale - gateway/ingest_api/routes/forward.py
- [[Send an email to the owner without exposing the recipient address in the…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Streaming variant of forward for OpenAI-compat agents (Hermes). Same inbound…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Target resolution + P1 middleware + inbound security pipeline — shared by the…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Telegram inbound webhook (P3 channel ownership). All Telegram messages…]] - rationale - gateway/ingest_api/routes/forward.py
- [[TestAgentIdPropagatedFromTarget]] - code - gateway/tests/test_forward_routing.py
- [[TestOutboundBlockedNotDelivered]] - code - gateway/tests/test_forward_routing.py
- [[TestOwnerSpoofingViaForwardBody]] - code - gateway/tests/test_forward_routing.py
- [[Tests for P3 Channel Ownership — Telegram webhook + email send. TDD red phase…]] - rationale - gateway/tests/test_channel_ownership.py
- [[Tests proving that agent_id=target.name (not default) flows into the security…]] - rationale - gateway/tests/test_forward_routing.py
- [[Tests that owner-bound email bypasses PII sanitisation. Root cause of the…]] - rationale - gateway/tests/test_email_owner_bypasses_pii.py
- [[Verify that the resolved target.name is used as agent_id in pipeline calls.]] - rationale - gateway/tests/test_forward_routing.py
- [[WS-E SCRUM-7374 a body-supplied user_id must NOT grant owner identity to the…]] - rationale - gateway/tests/test_forward_routing.py
- [[_BlockedOutboundPipeline]] - code - gateway/tests/test_forward_routing.py
- [[_InboundResult]] - code - gateway/ingest_api/routes/forward.py
- [[_PipelineCaptor]] - code - gateway/tests/test_forward_routing.py
- [[_is_email_recipient_allowed()]] - code - gateway/ingest_api/routes/forward.py
- [[_make_mock_app_state()]] - code - gateway/tests/test_forward_routing.py
- [[_passthrough_block_credentials()]] - code - gateway/tests/test_forward_routing.py
- [[_process_inbound()]] - code - gateway/ingest_api/routes/forward.py
- [[auth_dep()_2]] - code - gateway/ingest_api/routes/forward.py
- [[bypass_auth()]] - code - gateway/tests/test_channel_ownership.py
- [[bypass_auth()_1]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[client()_13]] - code - gateway/tests/test_channel_ownership.py
- [[client()_14]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[email_send()]] - code - gateway/ingest_api/routes/forward.py
- [[email_send_owner()]] - code - gateway/ingest_api/routes/forward.py
- [[field_validator_2]] - code
- [[fixture_92]] - code
- [[fixture_93]] - code
- [[forward.py]] - code - gateway/ingest_api/routes/forward.py
- [[forward_content()]] - code - gateway/ingest_api/routes/forward.py
- [[forward_content_stream()]] - code - gateway/ingest_api/routes/forward.py
- [[post_6]] - code
- [[process_inbound must receive metadata={'user_id' ...} from forward so that…]] - rationale - gateway/tests/test_forward_routing.py
- [[telegram_webhook()]] - code - gateway/ingest_api/routes/forward.py
- [[test_channel_ownership.py]] - code - gateway/tests/test_channel_ownership.py
- [[test_email_owner_bypasses_pii.py]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[test_forward_routing.py]] - code - gateway/tests/test_forward_routing.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ForwardRequest
SORT file.name ASC
```

## Connections to other communities
- 23 edges to [[_COMMUNITY_AgentTarget]]
- 11 edges to [[_COMMUNITY_ingest_apimodels.py]]
- 11 edges to [[_COMMUNITY_test_forward_stream.py]]
- 9 edges to [[_COMMUNITY_test_security.py]]
- 9 edges to [[_COMMUNITY_ingest_apimain.py]]
- 6 edges to [[_COMMUNITY_app]]
- 4 edges to [[_COMMUNITY_TestConfigValidation]]
- 4 edges to [[_COMMUNITY_test_main_simple.py]]
- 3 edges to [[_COMMUNITY_AsyncMock]]
- 3 edges to [[_COMMUNITY_UserSessionManager]]
- 3 edges to [[_COMMUNITY__TrustCaptor]]
- 3 edges to [[_COMMUNITY_make_event]]
- 3 edges to [[_COMMUNITY__get_gmail_app_password]]
- 2 edges to [[_COMMUNITY_ApprovalRequest]]
- 2 edges to [[_COMMUNITY_RBACConfig]]
- 2 edges to [[_COMMUNITY_GatewayEmailService]]
- 1 edge to [[_COMMUNITY_TestTelegramWebhook]]
- 1 edge to [[_COMMUNITY_test_config_validation.py]]
- 1 edge to [[_COMMUNITY_TestEmailSend]]
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]
- 1 edge to [[_COMMUNITY_management.py]]
- 1 edge to [[_COMMUNITY_PromptGuard]]

## Top bridge nodes
- [[forward.py]] - degree 42, connects to 12 communities
- [[ForwardRequest]] - degree 42, connects to 7 communities
- [[test_forward_routing.py]] - degree 14, connects to 3 communities
- [[email_send()]] - degree 11, connects to 3 communities
- [[forward_content()]] - degree 10, connects to 3 communities
