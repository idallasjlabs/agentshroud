---
source_file: "gateway/tests/test_telegram_proxy_outbound.py"
type: "rationale"
community: "_score_secure_development()"
location: "L1979"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_score_secure_development
---

# Missing content-type + empty text must not bypass message filtering (json path).

## Connections
- [[.test_json_without_content_type_empty_text_with_message_is_still_filtered()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_score_secure_development