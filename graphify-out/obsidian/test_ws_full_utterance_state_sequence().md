---
source_file: "gateway/tests/test_voice_gateway.py"
type: "code"
community: "Community 124"
location: "L924"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_124
---

# test_ws_full_utterance_state_sequence()

## Connections
- [[LISTEN → binary PCM → END → STT → forwardstream → TTS → PCM + END → idle.]] - `rationale_for` [EXTRACTED]
- [[_pcm_bytes()]] - `calls` [EXTRACTED]
- [[app()]] - `indirect_call` [INFERRED]
- [[mock_stream()_12]] - `indirect_call` [INFERRED]
- [[mock_stream()_14]] - `contains` [EXTRACTED]
- [[test_voice_gateway.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_124