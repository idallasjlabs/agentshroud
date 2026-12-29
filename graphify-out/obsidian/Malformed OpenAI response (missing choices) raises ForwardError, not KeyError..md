---
source_file: "gateway/tests/test_router_openai_translation.py"
type: "rationale"
community: "TestNormalizeForSpeech"
location: "L127"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestNormalizeForSpeech
---

# Malformed OpenAI response (missing choices) raises ForwardError, not KeyError.

## Connections
- [[test_openai_malformed_response_raises_forward_error()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestNormalizeForSpeech