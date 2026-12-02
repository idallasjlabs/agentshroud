---
source_file: "gateway/security/tool_result_sanitizer.py"
type: "code"
community: "Community 0"
location: "L25"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_0
---

# ToolResultPIIConfig

## Connections
- [[.__init__()_97]] - `method` [EXTRACTED]
- [[.__init__()_98]] - `references` [EXTRACTED]
- [[.get_config_for_tool()]] - `method` [EXTRACTED]
- [[.set_config()]] - `calls` [EXTRACTED]
- [[.test_default_config()_4]] - `calls` [EXTRACTED]
- [[.test_email_content_scanning()]] - `calls` [EXTRACTED]
- [[.test_icloud_contact_scanning()]] - `calls` [EXTRACTED]
- [[.test_sanitize_disabled()]] - `calls` [EXTRACTED]
- [[.test_tool_result_config_default_meets_floor()]] - `calls` [EXTRACTED]
- [[.test_tool_specific_config()]] - `calls` [EXTRACTED]
- [[.tool_config()]] - `calls` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[PII configuration with per-tool overrides]] - `rationale_for` [EXTRACTED]
- [[PIIConfig]] - `uses` [INFERRED]
- [[TestConfidenceFloor]] - `uses` [INFERRED]
- [[TestRealWorldScenarios]] - `uses` [INFERRED]
- [[TestToolResultPIIConfig]] - `uses` [INFERRED]
- [[TestToolResultSanitizer]] - `uses` [INFERRED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[test_tool_result_pii.py]] - `imports` [EXTRACTED]
- [[tool_result_sanitizer.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_0