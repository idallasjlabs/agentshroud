---
source_file: "gateway/tests/test_intel_pipeline.py"
type: "code"
community: "test_playback_state.c"
location: "L232"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_playback_statec
---

# CompetitiveIntelReport

## Connections
- [[._make_report()]] - `references` [EXTRACTED]
- [[.test_content_hash_is_deterministic()]] - `calls` [EXTRACTED]
- [[.test_different_content_different_hash()]] - `calls` [EXTRACTED]
- [[.test_empty_report_id_rejected()]] - `calls` [EXTRACTED]
- [[.test_empty_source_rejected()]] - `calls` [EXTRACTED]
- [[.test_full_valid_report()]] - `calls` [EXTRACTED]
- [[.test_minimal_valid_report()]] - `calls` [EXTRACTED]
- [[.test_missing_required_fields_raises()]] - `calls` [EXTRACTED]
- [[.test_report_has_content_hash()]] - `calls` [EXTRACTED]
- [[.test_report_roundtrips_via_json()]] - `calls` [EXTRACTED]
- [[.test_report_serialises_to_json()]] - `calls` [EXTRACTED]
- [[.test_report_with_whitespace_only_id_rejected()]] - `calls` [EXTRACTED]
- [[.test_report_with_whitespace_only_source_rejected()]] - `calls` [EXTRACTED]
- [[.test_verify_integrity_fails_after_tampering()]] - `calls` [EXTRACTED]
- [[.test_verify_integrity_passes_for_valid_report()]] - `calls` [EXTRACTED]
- [[CompetitiveIntelReport_1]] - `uses` [INFERRED]
- [[CompetitorEntry_1]] - `uses` [INFERRED]
- [[IntelReportStore]] - `uses` [INFERRED]
- [[ReportIntegrityError]] - `uses` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_playback_statec