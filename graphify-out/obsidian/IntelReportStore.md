---
source_file: "gateway/security/intel_report.py"
type: "code"
community: "Community 360"
location: "L194"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_360
---

# IntelReportStore

## Connections
- [[.__init__()_172]] - `method` [EXTRACTED]
- [[._load_latest_file()]] - `method` [EXTRACTED]
- [[.load_all()_1]] - `method` [EXTRACTED]
- [[.load_latest()]] - `method` [EXTRACTED]
- [[.save()_2]] - `method` [EXTRACTED]
- [[.store()_1]] - `references` [EXTRACTED]
- [[.test_chain_hash_links_reports()]] - `references` [EXTRACTED]
- [[.test_integrity_check_fails_for_tampered_file()]] - `references` [EXTRACTED]
- [[.test_integrity_check_passes_for_saved_report()]] - `references` [EXTRACTED]
- [[.test_load_all_returns_all_reports()]] - `references` [EXTRACTED]
- [[.test_load_all_skips_malformed_files()]] - `references` [EXTRACTED]
- [[.test_load_latest_returns_none_when_empty()]] - `references` [EXTRACTED]
- [[.test_multiple_saves_latest_is_newest()]] - `references` [EXTRACTED]
- [[.test_save_and_load_latest()]] - `references` [EXTRACTED]
- [[.test_save_with_corrupt_previous_file_falls_back_to_genesis()]] - `references` [EXTRACTED]
- [[.test_store_creates_directory()]] - `references` [EXTRACTED]
- [[.test_verified_report_persists_with_intact_hashchain()]] - `calls` [EXTRACTED]
- [[.test_verify_chain_empty_store_is_valid()]] - `references` [EXTRACTED]
- [[.test_verify_chain_fails_for_tampered_entry()]] - `references` [EXTRACTED]
- [[.test_verify_chain_passes_for_intact_store()]] - `references` [EXTRACTED]
- [[.verify_chain()_1]] - `method` [EXTRACTED]
- [[Persistent store for competitive intelligence reports. Each report is saved as…]] - `rationale_for` [EXTRACTED]
- [[TestIntelReportStore]] - `uses` [INFERRED]
- [[TestVerifyReport]] - `uses` [INFERRED]
- [[_intel_store()]] - `calls` [EXTRACTED]
- [[api.py_2]] - `imports` [EXTRACTED]
- [[intel_report.py]] - `contains` [EXTRACTED]
- [[test_citation_verifier.py]] - `imports` [EXTRACTED]
- [[test_intel_pipeline.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_360