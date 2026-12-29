---
source_file: "gateway/tests/test_telegram_proxy_outbound.py"
type: "rationale"
community: "bsp_iot_button_create()"
location: "L3269"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/bsp_iot_button_create
---

# Non-http schemes should never queue web-fetch approvals.

## Connections
- [[.test_raw_web_fetch_json_non_http_scheme_does_not_queue_approval()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/bsp_iot_button_create