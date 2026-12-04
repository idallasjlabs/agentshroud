---
type: community
members: 41
---

# forward.py

**Members:** 41 nodes

## Members
- [[dot-body_not_empty()]] - code - gateway/ingest_api/models.py
- [[dot-content_not_empty()]] - code - gateway/ingest_api/models.py
- [[dot-path_not_empty()]] - code - gateway/ingest_api/models.py
- [[dot-subject_not_empty()]] - code - gateway/ingest_api/models.py
- [[dot-validate_base64()]] - code - gateway/ingest_api/models.py
- [[dot-validate_source()]] - code - gateway/ingest_api/models.py
- [[Auth dependency that uses the app state config._3]] - rationale - gateway/ingest_api/routes/forward.py
- [[AuthRequired_3]] - code
- [[BaseModel_5]] - code
- [[Email send gateway (P3 channel ownership). The bot submits email send requests…]] - rationale - gateway/ingest_api/routes/forward.py
- [[EmailSendRequest]] - code - gateway/ingest_api/models.py
- [[Everything the post-routing forwarding steps (blocking or streaming) need, once…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Main ingest endpoint Receives data from iOS Shortcuts, browser extension, or…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Message forwarding routes. Core message forwarding endpoints -…]] - rationale - gateway/ingest_api/routes/forward.py
- [[OwnerEmailRequest]] - code - gateway/ingest_api/routes/forward.py
- [[Request_6]] - code
- [[Request to send an email through the gateway (P3 channel ownership). The bot…]] - rationale - gateway/ingest_api/models.py
- [[Request to write file content to an allowlisted SSH host. Unlike…]] - rationale - gateway/ingest_api/models.py
- [[Return True if the email address is on the pre-approved recipient list.]] - rationale - gateway/ingest_api/routes/forward.py
- [[SSHWriteFileRequest]] - code - gateway/ingest_api/models.py
- [[Send an email to the owner without exposing the recipient address in the…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Streaming variant of forward for OpenAI-compat agents (Hermes). Same inbound…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Target resolution + P1 middleware + inbound security pipeline — shared by the…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Telegram inbound webhook (P3 channel ownership). All Telegram messages…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Tests that owner-bound email bypasses PII sanitisation. Root cause of the…]] - rationale - gateway/tests/test_email_owner_bypasses_pii.py
- [[_InboundResult]] - code - gateway/ingest_api/routes/forward.py
- [[_is_email_recipient_allowed()]] - code - gateway/ingest_api/routes/forward.py
- [[_process_inbound()]] - code - gateway/ingest_api/routes/forward.py
- [[auth_dep()_4]] - code - gateway/ingest_api/routes/forward.py
- [[bypass_auth()_1]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[client()_16]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[email_send()]] - code - gateway/ingest_api/routes/forward.py
- [[email_send_owner()]] - code - gateway/ingest_api/routes/forward.py
- [[field_validator_3]] - code
- [[fixture_97]] - code
- [[forward.py]] - code - gateway/ingest_api/routes/forward.py
- [[forward_content()]] - code - gateway/ingest_api/routes/forward.py
- [[forward_content_stream()]] - code - gateway/ingest_api/routes/forward.py
- [[post_4]] - code
- [[telegram_webhook()]] - code - gateway/ingest_api/routes/forward.py
- [[test_email_owner_bypasses_pii.py]] - code - gateway/tests/test_email_owner_bypasses_pii.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/forwardpy
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_ForwardRequest]]
- 8 edges to [[_COMMUNITY_ingest_apimain.py]]
- 8 edges to [[_COMMUNITY_test_forward_stream.py]]
- 5 edges to [[_COMMUNITY_AgentTarget]]
- 5 edges to [[_COMMUNITY_BaseModel]]
- 4 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 4 edges to [[_COMMUNITY_app]]
- 3 edges to [[_COMMUNITY__get_gmail_app_password]]
- 2 edges to [[_COMMUNITY_ApprovalRequest]]
- 2 edges to [[_COMMUNITY_GatewayEmailService]]
- 2 edges to [[_COMMUNITY_WebhookReceiver]]
- 2 edges to [[_COMMUNITY_RBACConfig]]
- 1 edge to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]
- 1 edge to [[_COMMUNITY_UserSessionManager]]
- 1 edge to [[_COMMUNITY_pydantic]]
- 1 edge to [[_COMMUNITY_GatewayConfig]]
- 1 edge to [[_COMMUNITY_test_forward_routing.py]]

## Top bridge nodes
- [[forward.py]] - degree 42, connects to 16 communities
- [[forward_content()]] - degree 10, connects to 4 communities
- [[email_send()]] - degree 11, connects to 3 communities
- [[forward_content_stream()]] - degree 10, connects to 3 communities
- [[_process_inbound()]] - degree 9, connects to 3 communities
