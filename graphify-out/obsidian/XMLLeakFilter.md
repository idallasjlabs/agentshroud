---
source_file: "gateway/security/xml_leak_filter.py"
type: "code"
community: "Community 54"
location: "L47"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_54
---

# XMLLeakFilter

## Connections
- [[.__init__()_39]] - `calls` [EXTRACTED]
- [[.__init__()_1]] - `method` [EXTRACTED]
- [[.filter_function_calls_only()]] - `method` [EXTRACTED]
- [[.filter_response()]] - `method` [EXTRACTED]
- [[.scan_command_injection()]] - `method` [EXTRACTED]
- [[.setup_method()_1]] - `calls` [EXTRACTED]
- [[.xml_filter()]] - `calls` [EXTRACTED]
- [[Filter to remove sensitive XML and path information from outbound responses.]] - `rationale_for` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[TestCommandInjectionScan]] - `uses` [INFERRED]
- [[TestXMLLeakFilter]] - `uses` [INFERRED]
- [[enforcement-audit-script.py]] - `imports` [EXTRACTED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[run()]] - `calls` [EXTRACTED]
- [[test_xml_leak_filter.py]] - `imports` [EXTRACTED]
- [[xml_leak_filter.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_54