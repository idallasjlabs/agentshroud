---
source_file: "gateway/proxy/dns_forwarder.py"
type: "rationale"
community: "test_egress_callback_stale.py"
location: "L178"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_egress_callback_stalepy
---

# Process a single DNS query: log, forward, respond.

## Connections
- [[._handle_query()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_egress_callback_stalepy