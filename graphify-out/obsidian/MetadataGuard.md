---
source_file: "gateway/security/metadata_guard.py"
type: "code"
community: "Community 61"
location: "L36"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_61
---

# MetadataGuard

## Connections
- [[.__init__()_39]] - `calls` [EXTRACTED]
- [[.__init__()_84]] - `method` [EXTRACTED]
- [[.check_for_exif()]] - `method` [EXTRACTED]
- [[.check_oversized_headers()]] - `method` [EXTRACTED]
- [[.get_document_tag()]] - `method` [EXTRACTED]
- [[.guard()_3]] - `calls` [EXTRACTED]
- [[.sanitize_filename()]] - `method` [EXTRACTED]
- [[.sanitize_headers()]] - `method` [EXTRACTED]
- [[.sanitize_image_metadata()]] - `method` [EXTRACTED]
- [[.setup_method()_17]] - `calls` [EXTRACTED]
- [[.tag_document()]] - `method` [EXTRACTED]
- [[.test_metadata_guard_strips_internal_headers()]] - `calls` [INFERRED]
- [[.test_metadata_oversized_headers()]] - `calls` [EXTRACTED]
- [[.test_metadata_path_traversal_stripped()]] - `calls` [EXTRACTED]
- [[.test_metadata_sanitize_filename()]] - `calls` [EXTRACTED]
- [[Guards against metadata channel attacks and information disclosure.]] - `rationale_for` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[TestDocumentTagging]] - `uses` [INFERRED]
- [[TestInfoLeakage]] - `uses` [INFERRED]
- [[TestMetadataGuard]] - `uses` [INFERRED]
- [[TestNetworkSecurity]] - `uses` [INFERRED]
- [[deep_security_test()]] - `uses` [INFERRED]
- [[ingest_apimain.py]] - `imports` [EXTRACTED]
- [[metadata_guard.py]] - `contains` [EXTRACTED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[t_metadata()]] - `calls` [EXTRACTED]
- [[test_metadata_guard.py]] - `imports` [EXTRACTED]
- [[test_security_audit.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_61