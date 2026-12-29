---
source_file: "gateway/security/approval_hardening.py"
type: "rationale"
community: "test_voice_stt_model_ab.py"
location: "L345"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_voice_stt_model_abpy
---

# Check if a similar request is still in cooldown period.

## Connections
- [[.is_request_in_cooldown()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_voice_stt_model_abpy