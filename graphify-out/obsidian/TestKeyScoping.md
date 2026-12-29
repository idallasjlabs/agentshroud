---
source_file: "gateway/tests/test_key_vault.py"
type: "code"
community: "AgentShroud Security Architecture"
location: "L61"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/AgentShroud_Security_Architecture
---

# TestKeyScoping

## Connections
- [[.test_scope_enforcement_logged()]] - `method` [EXTRACTED]
- [[.test_scoped_agent_can_access()]] - `method` [EXTRACTED]
- [[.test_unscoped_agent_denied()]] - `method` [EXTRACTED]
- [[.test_wildcard_scope_allows_all()]] - `method` [EXTRACTED]
- [[KeyInjector]] - `uses` [INFERRED]
- [[KeyLeakDetector]] - `uses` [INFERRED]
- [[KeyVault]] - `uses` [INFERRED]
- [[KeyVaultConfig]] - `uses` [INFERRED]
- [[test_key_vault.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/AgentShroud_Security_Architecture