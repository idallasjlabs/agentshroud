---
source_file: "gateway/tests/test_telegram_proxy_outbound.py"
type: "rationale"
community: "CRITICAL — Must Fix Before Release"
location: "L452"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/CRITICAL__Must_Fix_Before_Release
---

# Plain NO_REPLY text should still be normalized to deterministic wait guidance.

## Connections
- [[.test_plain_no_reply_token_is_rewritten_to_wait_message()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/CRITICAL__Must_Fix_Before_Release