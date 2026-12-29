---
source_file: "gateway/security/intel_report.py"
type: "code"
community: "test_playback_state.c"
location: "L51"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/test_playback_statec
---

# ReportIntegrityError

## Connections
- [[.load_latest()]] - `calls` [EXTRACTED]
- [[CompetitiveIntelReport_2]] - `uses` [INFERRED]
- [[Exception]] - `inherits` [EXTRACTED]
- [[IntelReportStore_1]] - `uses` [INFERRED]
- [[Path_37]] - `uses` [INFERRED]
- [[Raised when a loaded report fails its hash integrity check.]] - `rationale_for` [EXTRACTED]
- [[TestCompetitiveIntelReportSchema]] - `uses` [INFERRED]
- [[TestIntelReportHashIntegrity]] - `uses` [INFERRED]
- [[TestIntelReportStore]] - `uses` [INFERRED]
- [[intel_report.py]] - `contains` [EXTRACTED]
- [[test_intel_pipeline.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/test_playback_statec