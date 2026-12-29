---
source_file: "gateway/tests/test_key_vault.py"
type: "code"
community: "AgentShroud Security Architecture"
location: "L141"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/AgentShroud_Security_Architecture
---

# TestKeyLeakDetection

## Connections
- [[.test_detect_api_key_patterns()]] - `method` [EXTRACTED]
- [[.test_detect_key_in_outbound()]] - `method` [EXTRACTED]
- [[.test_leak_detection_logged()]] - `method` [EXTRACTED]
- [[.test_no_leak_clean_message()]] - `method` [EXTRACTED]
- [[KeyInjector]] - `uses` [INFERRED]
- [[KeyLeakDetector]] - `uses` [INFERRED]
- [[KeyVault]] - `uses` [INFERRED]
- [[KeyVaultConfig]] - `uses` [INFERRED]
- [[test_key_vault.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/AgentShroud_Security_Architecture