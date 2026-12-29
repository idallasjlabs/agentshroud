---
source_file: "gateway/tests/test_forward_routing.py"
type: "rationale"
community: "TestNormalizeForSpeech"
location: "L306"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestNormalizeForSpeech
---

# Inbound passes; outbound returns blocked=True with the original text intact.

## Connections
- [[_BlockedOutboundPipeline]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestNormalizeForSpeech