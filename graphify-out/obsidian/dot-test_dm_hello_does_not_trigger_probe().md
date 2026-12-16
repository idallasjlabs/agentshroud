---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "._make_proxy"
location: "L9414"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_make_proxy
---

# .test_dm_hello_does_not_trigger_probe()

## Connections
- [[dot-_make_proxy()_1]] - `calls` [EXTRACTED]
- [[TestGroupPresenceProbe]] - `method` [EXTRACTED]
- [[The probe is group-only; 'hello' in a DM chat must not fire the ack.]] - `rationale_for` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_55]] - `references` [EXTRACTED]
- [[fake_send()_8]] - `contains` [EXTRACTED]
- [[fake_send()_14]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/_make_proxy
