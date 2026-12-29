---
source_file: "gateway/tests/test_telegram_proxy_outbound.py"
type: "rationale"
community: "test_anthropic_openai_translator.py"
location: "L4681"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_anthropic_openai_translatorpy
---

# Common LLM prose with 'risk:', 'tool:', 'id:' must NOT trigger the matcher.

## Connections
- [[.test_no_false_positive_on_generic_llm_response()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_anthropic_openai_translatorpy