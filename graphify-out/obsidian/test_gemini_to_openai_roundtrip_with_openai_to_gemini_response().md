---
source_file: "gateway/tests/test_gemini_openai_translator.py"
type: "code"
community: "_call_agent_stream()"
location: "L304"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_call_agent_stream
---

# test_gemini_to_openai_roundtrip_with_openai_to_gemini_response()

## Connections
- [[gemini_to_openai_response()]] - `calls` [EXTRACTED]
- [[openai_to_gemini_response (existing failover direction) and     gemini_to_openai]] - `rationale_for` [EXTRACTED]
- [[openai_to_gemini_response()]] - `calls` [EXTRACTED]
- [[test_gemini_openai_translator.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/_call_agent_stream