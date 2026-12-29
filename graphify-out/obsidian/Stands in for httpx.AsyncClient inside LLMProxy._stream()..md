---
source_file: "gateway/tests/test_llm_proxy_local_parity.py"
type: "rationale"
community: "test_scorecard_scoring.py"
location: "L1441"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_scorecard_scoringpy
---

# Stands in for httpx.AsyncClient inside LLMProxy._stream().

## Connections
- [[_FakeStreamClient]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_scorecard_scoringpy