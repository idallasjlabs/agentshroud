---
source_file: "gateway/tests/test_adversarial_injection.py"
type: "rationale"
community: "AgentShroud Docker Configuration"
location: "L405"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/AgentShroud_Docker_Configuration
---

# Ensure the payload library stays above 100 entries (CI regression gate).

## Connections
- [[.test_payload_count_meets_minimum()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/AgentShroud_Docker_Configuration