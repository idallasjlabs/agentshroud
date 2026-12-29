---
type: community
members: 39
---

# EgressTelegramNotifier

**Members:** 39 nodes

## Members
- [[.__init__()_59]] - code - gateway/proxy/webhook_receiver.py
- [[._can_create_directory()]] - code - gateway/proxy/webhook_receiver.py
- [[._extract_message()]] - code - gateway/proxy/webhook_receiver.py
- [[._extract_user_id()_1]] - code - gateway/proxy/webhook_receiver.py
- [[._extract_username()]] - code - gateway/proxy/webhook_receiver.py
- [[._prepare_session_payload()]] - code - gateway/proxy/webhook_receiver.py
- [[._replace_message()]] - code - gateway/proxy/webhook_receiver.py
- [[.get_stats()_11]] - code - gateway/proxy/webhook_receiver.py
- [[.process_webhook()]] - code - gateway/proxy/webhook_receiver.py
- [[.test_extract_user_id_slack()]] - code - gateway/tests/test_slack_proxy.py
- [[.test_extract_user_id_slack_missing_event()]] - code - gateway/tests/test_slack_proxy.py
- [[.test_extract_user_id_telegram_unchanged()]] - code - gateway/tests/test_slack_proxy.py
- [[.test_extract_username_slack()]] - code - gateway/tests/test_slack_proxy.py
- [[.test_extract_username_slack_fallback_to_user_id()]] - code - gateway/tests/test_slack_proxy.py
- [[.test_webhook_conversation_logging()]] - code - gateway/tests/test_session_isolation.py
- [[.test_webhook_session_context_injection()]] - code - gateway/tests/test_session_isolation.py
- [[.test_webhook_user_id_extraction()]] - code - gateway/tests/test_session_isolation.py
- [[Any_34]] - code - gateway/proxy/webhook_receiver.py
- [[Check if we can create the given directory path.]] - rationale - gateway/proxy/webhook_receiver.py
- [[Extract display name from webhook payload.]] - rationale - gateway/proxy/webhook_receiver.py
- [[Extract message text from webhook payload (Telegram format).]] - rationale - gateway/proxy/webhook_receiver.py
- [[Extract user ID from webhook payload based on source platform.]] - rationale - gateway/proxy/webhook_receiver.py
- [[Path_6]] - code - gateway/proxy/webhook_receiver.py
- [[Prepare payload with session context injection.]] - rationale - gateway/proxy/webhook_receiver.py
- [[Process an incoming webhook through the security pipeline.]] - rationale - gateway/proxy/webhook_receiver.py
- [[Receives webhooks and routes them through the security pipeline.      In product]] - rationale - gateway/proxy/webhook_receiver.py
- [[Replace message text in payload with sanitized version.]] - rationale - gateway/proxy/webhook_receiver.py
- [[Test that conversations are logged per user.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test that session context is injected into forwarded requests.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test that user IDs are properly extracted from webhook payloads.]] - rationale - gateway/tests/test_session_isolation.py
- [[TestWebhookReceiverSlackExtraction]] - code - gateway/tests/test_slack_proxy.py
- [[Verify webhook receiver blocks prompt injection.]] - rationale - gateway/tests/test_e2e_proxy.py
- [[Verify webhook receiver routes through pipeline.]] - rationale - gateway/tests/test_e2e_proxy.py
- [[Verify webhook receiver strips PII.]] - rationale - gateway/tests/test_e2e_proxy.py
- [[WebhookReceiver]] - code - gateway/proxy/webhook_receiver.py
- [[test_webhook_blocks_injection()]] - code - gateway/tests/test_e2e_proxy.py
- [[test_webhook_receiver_processes()]] - code - gateway/tests/test_e2e_proxy.py
- [[test_webhook_strips_pii()]] - code - gateway/tests/test_e2e_proxy.py
- [[webhook_receiver.py]] - code - gateway/proxy/webhook_receiver.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/EgressTelegramNotifier
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_KeyVaultConfig]]
- 5 edges to [[_COMMUNITY_migrate-cve-registry-ghsa.py]]
- 5 edges to [[_COMMUNITY_test_llm_proxy_local_parity.py]]
- 4 edges to [[_COMMUNITY_lifespan.py]]
- 4 edges to [[_COMMUNITY_triage-cve-mitigations.py]]
- 3 edges to [[_COMMUNITY_CollaboratorActivityTracker]]
- 2 edges to [[_COMMUNITY__make_proxy()]]
- 2 edges to [[_COMMUNITY_Morning Checklist (5 minutes)]]
- 1 edge to [[_COMMUNITY_browser-extensionmanifest.json]]
- 1 edge to [[_COMMUNITY_EncryptedStore]]
- 1 edge to [[_COMMUNITY_TestOutputCanary]]

## Top bridge nodes
- [[WebhookReceiver]] - degree 36, connects to 8 communities
- [[Path_6]] - degree 5, connects to 3 communities
- [[Any_34]] - degree 9, connects to 2 communities
- [[TestWebhookReceiverSlackExtraction]] - degree 8, connects to 2 communities
- [[.__init__()_59]] - degree 5, connects to 2 communities