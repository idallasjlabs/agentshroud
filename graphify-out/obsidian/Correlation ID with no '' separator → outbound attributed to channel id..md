---
source_file: "gateway/tests/test_slack_proxy_coverage.py"
type: "rationale"
community: "EncryptedStore"
location: "L136"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/EncryptedStore
---

# Correlation ID with no ':' separator → outbound attributed to channel id.

## Connections
- [[.test_cached_corr_without_colon_falls_back_to_channel()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/EncryptedStore