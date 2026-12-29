---
source_file: "gateway/tests/test_security_audit.py"
type: "rationale"
community: "test_telegram_proxy_outbound.py"
location: "L568"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_telegram_proxy_outboundpy
---

# Writing PII should be flagged even to allowed paths.

## Connections
- [[.test_write_pii_detection()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_telegram_proxy_outboundpy