---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "AgentShroud Security Policy - Final Decision"
location: "L8855"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/AgentShroud_Security_Policy_-_Final_Decision
---

# TestBotIsMentioned

## Connections
- [[.test_bot_command_with_username_matches()]] - `method` [EXTRACTED]
- [[.test_bot_command_without_username_not_matched()]] - `method` [EXTRACTED]
- [[.test_caption_entities_supported()]] - `method` [EXTRACTED]
- [[.test_direct_mention_matches()]] - `method` [EXTRACTED]
- [[.test_empty_bot_username_never_matches()]] - `method` [EXTRACTED]
- [[.test_mention_case_insensitive()]] - `method` [EXTRACTED]
- [[.test_mention_different_bot_not_matched()]] - `method` [EXTRACTED]
- [[.test_no_entities_not_matched()]] - `method` [EXTRACTED]
- [[MiddlewareResult]] - `uses` [INFERRED]
- [[RateLimiter]] - `uses` [INFERRED]
- [[TelegramAPIProxy]] - `uses` [INFERRED]
- [[Unit tests for TelegramAPIProxy._bot_is_mentioned().]] - `rationale_for` [EXTRACTED]
- [[test_telegram_proxy_inbound.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/AgentShroud_Security_Policy_-_Final_Decision