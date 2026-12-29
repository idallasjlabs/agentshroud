---
source_file: "gateway/tests/test_telegram_proxy_outbound.py"
type: "rationale"
community: "34 Security Modules Pipeline (P0-P3)"
location: "L1862"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/34_Security_Modules_Pipeline_P0-P3
---

# Missing content-type must not bypass outbound JSON leak filtering.

## Connections
- [[.test_json_without_content_type_is_still_filtered()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/34_Security_Modules_Pipeline_P0-P3