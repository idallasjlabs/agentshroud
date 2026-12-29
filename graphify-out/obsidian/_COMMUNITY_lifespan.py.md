---
type: community
members: 66
---

# lifespan.py

**Members:** 66 nodes

## Members
- [[.__init__()_102]] - code - gateway/security/key_vault.py
- [[.__init__()_103]] - code - gateway/security/key_vault.py
- [[.__init__()_104]] - code - gateway/security/key_vault.py
- [[._agent_in_scope()]] - code - gateway/security/key_vault.py
- [[._log_audit()]] - code - gateway/security/key_vault.py
- [[._make_vault_pipeline()]] - code - gateway/tests/test_pipeline_unit.py
- [[.check_value_match()]] - code - gateway/security/key_vault.py
- [[.delete_key()]] - code - gateway/security/key_vault.py
- [[.get_audit_log()_2]] - code - gateway/security/key_vault.py
- [[.get_key()]] - code - gateway/security/key_vault.py
- [[.inject_for_request()]] - code - gateway/security/key_vault.py
- [[.list_keys()]] - code - gateway/security/key_vault.py
- [[.redact()]] - code - gateway/security/key_vault.py
- [[.rotate_key()]] - code - gateway/security/key_vault.py
- [[.scan_outbound()]] - code - gateway/security/key_vault.py
- [[.store_key()]] - code - gateway/security/key_vault.py
- [[.test_clean_response_passes_unchanged()_1]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_default_config()_2]] - code - gateway/tests/test_key_vault.py
- [[.test_delete_key()]] - code - gateway/tests/test_key_vault.py
- [[.test_detect_api_key_patterns()]] - code - gateway/tests/test_key_vault.py
- [[.test_detect_key_in_outbound()]] - code - gateway/tests/test_key_vault.py
- [[.test_generic_key_pattern_audited_but_not_blocked()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_inject_auth_header()]] - code - gateway/tests/test_key_vault.py
- [[.test_inject_fails_for_unscoped()]] - code - gateway/tests/test_key_vault.py
- [[.test_inject_preserves_existing_headers()]] - code - gateway/tests/test_key_vault.py
- [[.test_key_leak_increments_sanitized_stat_and_audits()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_key_not_found()]] - code - gateway/tests/test_key_vault.py
- [[.test_key_redacted_from_string()]] - code - gateway/tests/test_key_vault.py
- [[.test_key_vault_init()]] - code - gateway/tests/test_security_audit.py
- [[.test_leak_detection_logged()]] - code - gateway/tests/test_key_vault.py
- [[.test_list_keys_no_values()]] - code - gateway/tests/test_key_vault.py
- [[.test_multiple_keys_redacted()]] - code - gateway/tests/test_key_vault.py
- [[.test_no_keys_unchanged()]] - code - gateway/tests/test_key_vault.py
- [[.test_no_leak_clean_message()]] - code - gateway/tests/test_key_vault.py
- [[.test_old_key_in_redaction_after_rotation()]] - code - gateway/tests/test_key_vault.py
- [[.test_partial_key_redacted()]] - code - gateway/tests/test_key_vault.py
- [[.test_rotate_key()]] - code - gateway/tests/test_key_vault.py
- [[.test_rotate_nonexistent_raises()]] - code - gateway/tests/test_key_vault.py
- [[.test_rotation_logged()]] - code - gateway/tests/test_key_vault.py
- [[.test_scope_enforcement_logged()]] - code - gateway/tests/test_key_vault.py
- [[.test_scoped_agent_can_access()]] - code - gateway/tests/test_key_vault.py
- [[.test_store_and_retrieve()]] - code - gateway/tests/test_key_vault.py
- [[.test_stored_key_value_redacted_from_outbound()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_unscoped_agent_denied()]] - code - gateway/tests/test_key_vault.py
- [[.test_wildcard_scope_allows_all()]] - code - gateway/tests/test_key_vault.py
- [[Check if any stored key values appear in text. Returns matching key names.]] - rationale - gateway/security/key_vault.py
- [[KeyAuditEvent]] - code - gateway/security/key_vault.py
- [[KeyEntry]] - code - gateway/security/key_vault.py
- [[KeyInjector]] - code - gateway/security/key_vault.py
- [[KeyLeakDetector]] - code - gateway/security/key_vault.py
- [[KeyLeakDetector wiring — stored credential values must never leave the gateway.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[KeyVault]] - code - gateway/security/key_vault.py
- [[KeyVaultConfig]] - code - gateway/security/key_vault.py
- [[LeakScanResult]] - code - gateway/security/key_vault.py
- [[TestKeyInjection]] - code - gateway/tests/test_key_vault.py
- [[TestKeyLeakDetection]] - code - gateway/tests/test_key_vault.py
- [[TestKeyLeakDetection_1]] - code - gateway/tests/test_pipeline_unit.py
- [[TestKeyRedaction]] - code - gateway/tests/test_key_vault.py
- [[TestKeyRotation]] - code - gateway/tests/test_key_vault.py
- [[TestKeyScoping]] - code - gateway/tests/test_key_vault.py
- [[TestKeyStorage]] - code - gateway/tests/test_key_vault.py
- [[TestKeyVaultConfig]] - code - gateway/tests/test_key_vault.py
- [[config()]] - code - gateway/tests/test_key_vault.py
- [[key_vault.py]] - code - gateway/security/key_vault.py
- [[test_key_vault.py]] - code - gateway/tests/test_key_vault.py
- [[vault()]] - code - gateway/tests/test_key_vault.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/lifespanpy
SORT file.name ASC
```

## Connections to other communities
- 40 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 25 edges to [[_COMMUNITY_api.py]]
- 7 edges to [[_COMMUNITY_WebProxy]]
- 3 edges to [[_COMMUNITY_gen.py]]
- 1 edge to [[_COMMUNITY_Production Safety Checklist (SKILL)]]
- 1 edge to [[_COMMUNITY_The 8D Investigation Process]]
- 1 edge to [[_COMMUNITY_test_agent_cve_registry.py]]
- 1 edge to [[_COMMUNITY_Quick Reference Commands]]
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]
- 1 edge to [[_COMMUNITY_test_soc_router_coverage.py]]
- 1 edge to [[_COMMUNITY__make_tm()]]
- 1 edge to [[_COMMUNITY_EncryptedStore]]

## Top bridge nodes
- [[TestKeyLeakDetection_1]] - degree 26, connects to 10 communities
- [[KeyVault]] - degree 51, connects to 4 communities
- [[KeyVaultConfig]] - degree 39, connects to 4 communities
- [[KeyLeakDetector]] - degree 29, connects to 3 communities
- [[._make_vault_pipeline()]] - degree 10, connects to 1 community