---
source_file: "gateway/tests/test_intel_pipeline.py"
type: "code"
community: "test_playback_state.c"
location: "L36"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_playback_statec
---

# TestCompetitiveIntelReportSchema

## Connections
- [[.test_empty_report_id_rejected()]] - `method` [EXTRACTED]
- [[.test_empty_source_rejected()]] - `method` [EXTRACTED]
- [[.test_full_valid_report()]] - `method` [EXTRACTED]
- [[.test_minimal_valid_report()]] - `method` [EXTRACTED]
- [[.test_missing_required_fields_raises()]] - `method` [EXTRACTED]
- [[.test_negative_security_score_rejected()]] - `method` [EXTRACTED]
- [[.test_report_roundtrips_via_json()]] - `method` [EXTRACTED]
- [[.test_report_serialises_to_json()]] - `method` [EXTRACTED]
- [[.test_security_score_above_max_rejected()]] - `method` [EXTRACTED]
- [[CompetitiveIntelReport_1]] - `uses` [INFERRED]
- [[CompetitorEntry_1]] - `uses` [INFERRED]
- [[IntelReportStore]] - `uses` [INFERRED]
- [[ReportIntegrityError]] - `uses` [INFERRED]
- [[Tests for Pydantic model validation.]] - `rationale_for` [EXTRACTED]
- [[test_intel_pipeline.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_playback_statec