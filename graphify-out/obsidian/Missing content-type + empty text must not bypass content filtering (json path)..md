---
source_file: "gateway/tests/test_telegram_proxy_outbound.py"
type: "rationale"
community: "I - Information Disclosure"
location: "L2010"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/I_-_Information_Disclosure
---

# Missing content-type + empty text must not bypass content filtering (json path).

## Connections
- [[.test_json_without_content_type_empty_text_with_content_is_still_filtered()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/I_-_Information_Disclosure