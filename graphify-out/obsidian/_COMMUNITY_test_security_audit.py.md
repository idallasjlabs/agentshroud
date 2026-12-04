---
type: community
members: 54
---

# test_security_audit.py

**Members:** 54 nodes

## Members
- [[dot-__init__()_194]] - code - gateway/security/metadata_guard.py
- [[dot-check_for_exif()]] - code - gateway/security/metadata_guard.py
- [[dot-check_oversized_headers()]] - code - gateway/security/metadata_guard.py
- [[dot-get_document_tag()]] - code - gateway/security/metadata_guard.py
- [[dot-guard()_3]] - code - gateway/tests/test_metadata_guard.py
- [[dot-sanitize_filename()]] - code - gateway/security/metadata_guard.py
- [[dot-sanitize_headers()]] - code - gateway/security/metadata_guard.py
- [[dot-sanitize_image_metadata()]] - code - gateway/security/metadata_guard.py
- [[dot-shannon_entropy()]] - code - gateway/security/dns_filter.py
- [[dot-tag_document()]] - code - gateway/security/metadata_guard.py
- [[dot-test_browser_security_loaded()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_dns_entropy_calculator()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_dns_filter_config()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_dns_low_entropy_legit()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_document_tag_creation()]] - code - gateway/tests/test_metadata_guard.py
- [[dot-test_document_tag_lookup_by_hash()]] - code - gateway/tests/test_metadata_guard.py
- [[dot-test_document_tag_untrusted_source()]] - code - gateway/tests/test_metadata_guard.py
- [[dot-test_egress_filter_loaded()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_egress_monitor_loaded()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_empty_string()]] - code - gateway/tests/test_dns_filter.py
- [[dot-test_get_document_tag_unknown_hash_returns_none()]] - code - gateway/tests/test_metadata_guard.py
- [[dot-test_high_entropy_string()]] - code - gateway/tests/test_dns_filter.py
- [[dot-test_low_entropy_string()]] - code - gateway/tests/test_dns_filter.py
- [[dot-test_metadata_oversized_headers()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_metadata_path_traversal_stripped()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_metadata_sanitize_filename()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_network_validator_importable()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_oauth_redirect_mismatch()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_tag_document_different_content_different_hash()]] - code - gateway/tests/test_metadata_guard.py
- [[Check if binary data contains EXIF metadata.]] - rationale - gateway/security/metadata_guard.py
- [[Check if headers exceed size limits.]] - rationale - gateway/security/metadata_guard.py
- [[Create and store a provenance tag for a document.]] - rationale - gateway/security/metadata_guard.py
- [[DocumentTag]] - code - gateway/security/metadata_guard.py
- [[EntropyCalculator]] - code - gateway/security/dns_filter.py
- [[Guards against metadata channel attacks and information disclosure.]] - rationale - gateway/security/metadata_guard.py
- [[High-entropy domains (potential tunneling).]] - rationale - gateway/tests/test_security_audit.py
- [[Legit domains have lower entropy.]] - rationale - gateway/tests/test_security_audit.py
- [[Look up a document tag by its SHA-256 content hash.]] - rationale - gateway/security/metadata_guard.py
- [[Metadata Channel Guard - Security Hardening Module Sanitize HTTP headers, image…]] - rationale - gateway/security/metadata_guard.py
- [[MetadataGuard]] - code - gateway/security/metadata_guard.py
- [[Provenance record for a document ingested into the agent context.]] - rationale - gateway/security/metadata_guard.py
- [[RedirectMismatch]] - code - gateway/security/oauth_security.py
- [[Remove EXIF metadata from image data if present.]] - rationale - gateway/security/metadata_guard.py
- [[Sanitize HTTP headers by removing sensitive information.]] - rationale - gateway/security/metadata_guard.py
- [[Sanitize filename by removing unicode control characters and normalizing.]] - rationale - gateway/security/metadata_guard.py
- [[Test DNS filtering, SSRF prevention, and egress control.]] - rationale - gateway/tests/test_security_audit.py
- [[TestDocumentTagging]] - code - gateway/tests/test_metadata_guard.py
- [[TestEntropyCalculator]] - code - gateway/tests/test_dns_filter.py
- [[TestNetworkSecurity]] - code - gateway/tests/test_security_audit.py
- [[Tests for Metadata Channel Guard]] - rationale - gateway/tests/test_metadata_guard.py
- [[fixture_120]] - code
- [[metadata_guard.py]] - code - gateway/security/metadata_guard.py
- [[test_metadata_guard.py]] - code - gateway/tests/test_metadata_guard.py
- [[test_security_audit.py]] - code - gateway/tests/test_security_audit.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_security_auditpy
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_MiddlewareManager]]
- 7 edges to [[_COMMUNITY_DNSFilterConfig]]
- 6 edges to [[_COMMUNITY_OAuthSecurityValidator]]
- 4 edges to [[_COMMUNITY_PipelineAction]]
- 4 edges to [[_COMMUNITY_deep_security_test]]
- 4 edges to [[_COMMUNITY_EnvironmentGuard]]
- 3 edges to [[_COMMUNITY_EgressPolicy]]
- 3 edges to [[_COMMUNITY_ResourceGuard]]
- 3 edges to [[_COMMUNITY_TestMetadataGuard_1]]
- 2 edges to [[_COMMUNITY_EncryptedStore]]
- 2 edges to [[_COMMUNITY_TestInfoLeakage]]
- 2 edges to [[_COMMUNITY_AlertDispatcher]]
- 2 edges to [[_COMMUNITY_KeyVault]]
- 2 edges to [[_COMMUNITY_EgressEvent]]
- 2 edges to [[_COMMUNITY_BrowserSecurityGuard]]
- 2 edges to [[_COMMUNITY_NetworkValidator]]
- 2 edges to [[_COMMUNITY_SubagentMonitor]]
- 1 edge to [[_COMMUNITY_PIIConfig]]
- 1 edge to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY_TestSupplyChain]]
- 1 edge to [[_COMMUNITY_GitGuard]]
- 1 edge to [[_COMMUNITY_TestPIIDetection]]
- 1 edge to [[_COMMUNITY_TestFileSandbox]]
- 1 edge to [[_COMMUNITY_AgentRegistry]]
- 1 edge to [[_COMMUNITY_ServerConfig]]
- 1 edge to [[_COMMUNITY_TestPromptGuard]]
- 1 edge to [[_COMMUNITY_PromptGuard]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_LogSanitizer]]
- 1 edge to [[_COMMUNITY_ContextGuard]]
- 1 edge to [[_COMMUNITY_TestContextGuard]]
- 1 edge to [[_COMMUNITY_ContainerSnapshot]]
- 1 edge to [[_COMMUNITY_DriftDetector]]
- 1 edge to [[_COMMUNITY_test_canary.py]]
- 1 edge to [[_COMMUNITY_run_trivy_scan]]
- 1 edge to [[_COMMUNITY_test_security_toolchain.py]]
- 1 edge to [[_COMMUNITY_generate_report]]
- 1 edge to [[_COMMUNITY_parse_trivy_output]]
- 1 edge to [[_COMMUNITY_get_wazuh_summary]]

## Top bridge nodes
- [[test_security_audit.py]] - degree 54, connects to 36 communities
- [[MetadataGuard]] - degree 28, connects to 5 communities
- [[TestNetworkSecurity]] - degree 21, connects to 5 communities
- [[dot-shannon_entropy()]] - degree 8, connects to 2 communities
- [[EntropyCalculator]] - degree 7, connects to 2 communities
