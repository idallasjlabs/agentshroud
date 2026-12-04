---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "rationale"
community: "asyncio"
location: "L6281"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/asyncio
---

# Internal/non-routable pseudo-TLDs should not enter approval queue.

## Connections
- [[dot-test_non_owner_internal_suffix_domain_does_not_queue_egress_preflight()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/asyncio
