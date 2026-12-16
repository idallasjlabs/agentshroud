---
source_file: "gateway/tests/test_telegram_proxy_outbound.py"
type: "rationale"
community: ".test_raw_tool_call_json_never_leaks"
location: "L411"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_raw_tool_call_json_never_leaks
---

# Raw tool-call JSON blobs must be suppressed before Telegram delivery.

## Connections
- [[dot-test_raw_tool_call_json_never_leaks()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_raw_tool_call_json_never_leaks
