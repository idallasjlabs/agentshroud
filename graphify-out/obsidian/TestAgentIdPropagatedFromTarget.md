---
source_file: "gateway/tests/test_forward_routing.py"
type: "code"
community: "test_anthropic_openai_translator.py"
location: "L96"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_anthropic_openai_translatorpy
---

# TestAgentIdPropagatedFromTarget

## Connections
- [[._run_forward()]] - `method` [EXTRACTED]
- [[.test_agent_id_propagated_for_hermes()]] - `method` [EXTRACTED]
- [[.test_agent_id_propagated_for_openclaw()]] - `method` [EXTRACTED]
- [[.test_default_not_used_in_pipeline()]] - `method` [EXTRACTED]
- [[.test_forward_passes_user_id_in_metadata_to_process_inbound()]] - `method` [EXTRACTED]
- [[AgentTarget]] - `uses` [INFERRED]
- [[ForwardRequest]] - `uses` [INFERRED]
- [[Verify that the resolved target.name is used as agent_id in pipeline calls.]] - `rationale_for` [EXTRACTED]
- [[test_forward_routing.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_anthropic_openai_translatorpy