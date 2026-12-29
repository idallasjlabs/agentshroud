---
source_file: "gateway/tests/test_llm_proxy_local_parity.py"
type: "rationale"
community: ".proxy_messages()"
location: "L665"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/proxy_messages
---

# Hermes sends OpenAI-compat requests; local qwen3 model routes to LM Studio.

## Connections
- [[test_hermes_openai_path_local_model_routed_correctly()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/proxy_messages