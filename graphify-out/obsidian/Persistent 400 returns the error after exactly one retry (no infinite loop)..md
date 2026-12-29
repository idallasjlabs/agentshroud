---
source_file: "gateway/tests/test_telegram_proxy_outbound.py"
type: "rationale"
community: "KeyVault"
location: "L4581"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/KeyVault
---

# Persistent 400 returns the error after exactly one retry (no infinite loop).

## Connections
- [[.test_400_retry_no_loop()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/KeyVault