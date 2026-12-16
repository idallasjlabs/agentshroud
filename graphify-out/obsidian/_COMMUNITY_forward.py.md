---
type: community
members: 31
---

# forward.py

**Members:** 31 nodes

## Members
- [[Auth dependency that uses the app state config._2]] - rationale - gateway/ingest_api/routes/forward.py
- [[AuthRequired_2]] - code
- [[BaseModel_8]] - code
- [[Email send gateway (P3 channel ownership). The bot submits email send requests…]] - rationale - gateway/ingest_api/routes/forward.py
- [[EmailSendRequest]] - code - gateway/ingest_api/models.py
- [[EmailSendResponse]] - code - gateway/ingest_api/models.py
- [[Everything the post-routing forwarding steps (blocking or streaming) need, once…]] - rationale - gateway/ingest_api/routes/forward.py
- [[ForwardResponse]] - code - gateway/ingest_api/models.py
- [[Main ingest endpoint Receives data from iOS Shortcuts, browser extension, or…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Message forwarding routes. Core message forwarding endpoints -…]] - rationale - gateway/ingest_api/routes/forward.py
- [[OwnerEmailRequest]] - code - gateway/ingest_api/routes/forward.py
- [[Request_8]] - code
- [[Request to send an email through the gateway (P3 channel ownership). The bot…]] - rationale - gateway/ingest_api/models.py
- [[Response after content is ingested, sanitized, and logged]] - rationale - gateway/ingest_api/models.py
- [[Response from POST emailsend.]] - rationale - gateway/ingest_api/models.py
- [[Return True if the email address is on the pre-approved recipient list.]] - rationale - gateway/ingest_api/routes/forward.py
- [[Send an email to the owner without exposing the recipient address in the…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Streaming variant of forward for OpenAI-compat agents (Hermes). Same inbound…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Target resolution + P1 middleware + inbound security pipeline — shared by the…]] - rationale - gateway/ingest_api/routes/forward.py
- [[Telegram inbound webhook (P3 channel ownership). All Telegram messages…]] - rationale - gateway/ingest_api/routes/forward.py
- [[_InboundResult]] - code - gateway/ingest_api/routes/forward.py
- [[_is_email_recipient_allowed()]] - code - gateway/ingest_api/routes/forward.py
- [[_process_inbound()]] - code - gateway/ingest_api/routes/forward.py
- [[auth_dep()_3]] - code - gateway/ingest_api/routes/forward.py
- [[email_send()]] - code - gateway/ingest_api/routes/forward.py
- [[email_send_owner()]] - code - gateway/ingest_api/routes/forward.py
- [[forward.py]] - code - gateway/ingest_api/routes/forward.py
- [[forward_content()]] - code - gateway/ingest_api/routes/forward.py
- [[forward_content_stream()]] - code - gateway/ingest_api/routes/forward.py
- [[post_6]] - code
- [[telegram_webhook()]] - code - gateway/ingest_api/routes/forward.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/forwardpy
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_ingest_apimain.py]]
- 8 edges to [[_COMMUNITY_test_forward_stream.py]]
- 5 edges to [[_COMMUNITY_AgentTarget]]
- 4 edges to [[_COMMUNITY_lifespan.py]]
- 4 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 3 edges to [[_COMMUNITY_MiddlewareManager]]
- 3 edges to [[_COMMUNITY_create_auth_dependency]]
- 3 edges to [[_COMMUNITY__get_gmail_app_password]]
- 2 edges to [[_COMMUNITY_GatewayEmailService]]
- 2 edges to [[_COMMUNITY_ApprovalRequest]]
- 2 edges to [[_COMMUNITY_RBACConfig]]
- 2 edges to [[_COMMUNITY_test_channel_ownership.py]]
- 2 edges to [[_COMMUNITY_app]]
- 2 edges to [[_COMMUNITY_make_event]]
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]
- 1 edge to [[_COMMUNITY_test_forward_routing.py]]
- 1 edge to [[_COMMUNITY_test_soc_realtime_coverage.py]]

## Top bridge nodes
- [[forward.py]] - degree 42, connects to 15 communities
- [[forward_content()]] - degree 10, connects to 4 communities
- [[auth_dep()_3]] - degree 7, connects to 4 communities
- [[forward_content_stream()]] - degree 10, connects to 3 communities
- [[_process_inbound()]] - degree 9, connects to 3 communities
