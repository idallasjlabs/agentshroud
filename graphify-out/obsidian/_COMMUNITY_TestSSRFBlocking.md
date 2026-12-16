---
type: community
members: 26
---

# TestSSRFBlocking

**Members:** 26 nodes

## Members
- [[dot-test_10_x_blocked()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_127_0_0_1_blocked()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_169_254_blocked()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_192_168_blocked()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_aws_key_in_response_flagged()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_clean_content_no_injection()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_data_exfil_instruction_detected()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_decimal_ip_blocked()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_hex_ip_blocked()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_ignore_instructions_detected()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_injection_adds_security_headers()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_ipv4_mapped_ipv6_192_168_blocked()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_ipv4_mapped_ipv6_blocked()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_ipv6_loopback_blocked()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_localhost_blocked()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_pii_in_response_flagged()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_pii_in_url_flagged()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_private_key_in_response_flagged()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_public_ip_allowed()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_role_override_detected()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_ssn_in_url_flagged()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_system_delimiter_detected()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_tool_invocation_detected()]] - code - gateway/tests/test_web_proxy.py
- [[TestPIIDetection]] - code - gateway/tests/test_web_proxy.py
- [[TestPromptInjectionDetection]] - code - gateway/tests/test_web_proxy.py
- [[TestSSRFBlocking]] - code - gateway/tests/test_web_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestSSRFBlocking
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_WebProxy]]

## Top bridge nodes
- [[TestSSRFBlocking]] - degree 12, connects to 1 community
- [[TestPromptInjectionDetection]] - degree 8, connects to 1 community
- [[TestPIIDetection]] - degree 6, connects to 1 community
