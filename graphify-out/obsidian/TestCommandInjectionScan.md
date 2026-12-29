---
source_file: "gateway/tests/test_xml_leak_filter.py"
type: "code"
community: "What You Must Do When Invoked"
location: "L101"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/What_You_Must_Do_When_Invoked
---

# TestCommandInjectionScan

## Connections
- [[.test_clean_text_passes()]] - `method` [EXTRACTED]
- [[.test_empty_text_returns_clean()]] - `method` [EXTRACTED]
- [[.test_python_eval_detected()]] - `method` [EXTRACTED]
- [[.test_shell_injection_detected()]] - `method` [EXTRACTED]
- [[.test_sql_injection_detected()]] - `method` [EXTRACTED]
- [[.xml_filter()]] - `method` [EXTRACTED]
- [[FilterResult_1]] - `uses` [INFERRED]
- [[XMLLeakFilter]] - `uses` [INFERRED]
- [[test_xml_leak_filter.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/What_You_Must_Do_When_Invoked