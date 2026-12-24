---
source_file: "gateway/proxy/telegram_proxy.py"
type: "code"
community: "._is_valid_domain_name"
location: "L4072"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_is_valid_domain_name
---

# ._trigger_web_fetch_approval()

## Connections
- [[dot-_filter_inbound_updates()]] - `calls` [EXTRACTED]
- [[dot-_handle_outbound_tool_calls()]] - `calls` [EXTRACTED]
- [[dot-_is_valid_domain_name()]] - `calls` [EXTRACTED]
- [[dot-_looks_like_filename_reference()]] - `calls` [EXTRACTED]
- [[Any_84]] - `references` [EXTRACTED]
- [[Queue an interactive egress approval when raw web_fetch JSON leaks.]] - `rationale_for` [EXTRACTED]
- [[TelegramAPIProxy]] - `method` [EXTRACTED]
- [[_app_state()_1]] - `indirect_call` [INFERRED]
- [[normalize_input()]] - `calls` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/_is_valid_domain_name
