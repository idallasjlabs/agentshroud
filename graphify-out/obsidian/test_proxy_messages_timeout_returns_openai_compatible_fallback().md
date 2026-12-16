---
source_file: "gateway/tests/test_llm_proxy.py"
type: "code"
community: "LLMProxy"
location: "L320"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/LLMProxy
---

# test_proxy_messages_timeout_returns_openai_compatible_fallback()

## Connections
- [[LLMProxy]] - `uses` [INFERRED]
- [[_FakeSanitizer]] - `calls` [EXTRACTED]
- [[_fake_forward()_6]] - `contains` [EXTRACTED]
- [[_fake_forward()_2]] - `indirect_call` [INFERRED]
- [[asyncio_48]] - `references` [EXTRACTED]
- [[test_llm_proxy.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/LLMProxy
