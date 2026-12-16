---
source_file: "gateway/tests/test_clamav_pipeline.py"
type: "code"
community: "PipelineAction"
location: "L133"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/PipelineAction
---

# test_pipeline_clamav_clean_payload()

## Connections
- [[AsyncMock]] - `calls` [INFERRED]
- [[Clean base64 payload → FORWARD.]] - `rationale_for` [EXTRACTED]
- [[PipelineAction]] - `uses` [INFERRED]
- [[_b64_payload()]] - `calls` [EXTRACTED]
- [[_make_pipeline()_1]] - `calls` [EXTRACTED]
- [[asyncio_10]] - `references` [EXTRACTED]
- [[test_clamav_pipeline.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/PipelineAction
