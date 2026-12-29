---
source_file: "gateway/security/a2a_policy.py"
type: "rationale"
community: "test_voice_gateway.py"
location: "L303"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_voice_gatewaypy
---

# Hardened SSRF guard for A2A push-notification callback URLs.      Independent mi

## Connections
- [[is_safe_a2a_callback_url()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_voice_gatewaypy