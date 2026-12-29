---
source_file: "gateway/tests/test_slack_proxy.py"
type: "code"
community: "test_llm_proxy_local_parity.py"
location: "L27"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_llm_proxy_local_paritypy
---

# TestProxyOutbound

## Connections
- [[.test_chat_postmessage_content_scanned()]] - `method` [EXTRACTED]
- [[.test_chat_update_content_scanned()]] - `method` [EXTRACTED]
- [[.test_get_stats_returns_counters()]] - `method` [EXTRACTED]
- [[.test_no_bot_token_returns_error()]] - `method` [EXTRACTED]
- [[.test_non_message_method_not_scanned()]] - `method` [EXTRACTED]
- [[.test_outbound_blocked_returns_error()]] - `method` [EXTRACTED]
- [[.test_sanitized_text_replaces_original()]] - `method` [EXTRACTED]
- [[.test_system_notification_skips_pipeline()]] - `method` [EXTRACTED]
- [[.test_urlencoded_body_parsed()]] - `method` [EXTRACTED]
- [[SlackAPIProxy]] - `uses` [INFERRED]
- [[WebhookReceiver]] - `uses` [INFERRED]
- [[test_slack_proxy.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_llm_proxy_local_paritypy