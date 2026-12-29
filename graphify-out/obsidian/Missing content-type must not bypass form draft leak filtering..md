---
source_file: "gateway/tests/test_telegram_proxy_outbound.py"
type: "rationale"
community: "launch-instance.sh"
location: "L1875"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/launch-instancesh
---

# Missing content-type must not bypass form draft leak filtering.

## Connections
- [[.test_urlencoded_without_content_type_draft_is_still_filtered()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/launch-instancesh