---
source_file: "gateway/tests/test_llm_proxy_local_parity.py"
type: "code"
community: "test_scorecard_scoring.py"
location: "L1440"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_scorecard_scoringpy
---

# _FakeStreamClient

## Connections
- [[.__aenter__()_6]] - `method` [EXTRACTED]
- [[.__aexit__()_6]] - `method` [EXTRACTED]
- [[.__init__()_196]] - `method` [EXTRACTED]
- [[.stream()_1]] - `method` [EXTRACTED]
- [[LLMProxy]] - `uses` [INFERRED]
- [[ResourceGuard]] - `uses` [INFERRED]
- [[ResourceLimits]] - `uses` [INFERRED]
- [[Stands in for httpx.AsyncClient inside LLMProxy._stream().]] - `rationale_for` [EXTRACTED]
- [[VRAMHeadroomError]] - `uses` [INFERRED]
- [[test_llm_proxy_local_parity.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_scorecard_scoringpy