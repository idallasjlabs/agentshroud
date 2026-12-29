---
source_file: "gateway/tests/test_differential_pii_detector.py"
type: "code"
community: "TestCollaboratorPromptClassifiers"
location: "L168"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/TestCollaboratorPromptClassifiers
---

# TestStandardPIIAlwaysCaught

## Connections
- [[.test_clean_content_no_hits()]] - `method` [EXTRACTED]
- [[.test_plain_email_caught_in_prompt()]] - `method` [EXTRACTED]
- [[.test_plain_email_caught_in_tool_result()]] - `method` [EXTRACTED]
- [[.test_us_ssn_caught_in_tool_result()]] - `method` [EXTRACTED]
- [[DifferentialPIIConfig]] - `uses` [INFERRED]
- [[DifferentialPIIDetector]] - `uses` [INFERRED]
- [[PIIHit]] - `uses` [INFERRED]
- [[PIIHitSeverity]] - `uses` [INFERRED]
- [[test_differential_pii_detector.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/TestCollaboratorPromptClassifiers