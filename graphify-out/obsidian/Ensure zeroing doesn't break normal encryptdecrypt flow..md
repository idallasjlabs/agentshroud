---
source_file: "gateway/tests/test_security_hardening.py"
type: "rationale"
community: "test_telegram_proxy_outbound.py"
location: "L783"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_telegram_proxy_outboundpy
---

# Ensure zeroing doesn't break normal encrypt/decrypt flow.

## Connections
- [[.test_encrypt_decrypt_still_works_after_zeroing()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_telegram_proxy_outboundpy