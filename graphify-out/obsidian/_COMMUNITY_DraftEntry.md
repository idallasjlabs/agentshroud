---
type: community
members: 47
---

# DraftEntry

**Members:** 47 nodes

## Members
- [[.config()_1]] - code - gateway/tests/test_config_validation.py
- [[.config()_2]] - code - gateway/tests/test_config_validation.py
- [[.config()_3]] - code - gateway/tests/test_config_validation.py
- [[.test_approval_queue_enabled()]] - code - gateway/tests/test_config_validation.py
- [[.test_approval_queue_enabled()_1]] - code - gateway/tests/test_config_validation.py
- [[.test_container_hardening()]] - code - gateway/tests/test_config_validation.py
- [[.test_drift_detector_enabled()]] - code - gateway/tests/test_config_validation.py
- [[.test_egress_filter_enabled()]] - code - gateway/tests/test_config_validation.py
- [[.test_encrypted_store_enabled()]] - code - gateway/tests/test_config_validation.py
- [[.test_extensive_approval_actions()]] - code - gateway/tests/test_config_validation.py
- [[.test_file_exists()]] - code - gateway/tests/test_config_validation.py
- [[.test_has_auth_token()]] - code - gateway/tests/test_config_validation.py
- [[.test_has_auth_token_placeholder()]] - code - gateway/tests/test_config_validation.py
- [[.test_has_gateway_bind()]] - code - gateway/tests/test_config_validation.py
- [[.test_has_gateway_port()]] - code - gateway/tests/test_config_validation.py
- [[.test_has_log_level()]] - code - gateway/tests/test_config_validation.py
- [[.test_has_memory_limit()]] - code - gateway/tests/test_config_validation.py
- [[.test_has_seccomp_profile()]] - code - gateway/tests/test_config_validation.py
- [[.test_kill_switch_enabled()]] - code - gateway/tests/test_config_validation.py
- [[.test_kill_switch_enabled()_1]] - code - gateway/tests/test_config_validation.py
- [[.test_lifespan_uvicorn_warning_filter_drops_invalid_http_noise()]] - code - gateway/tests/test_config_validation.py
- [[.test_long_retention()]] - code - gateway/tests/test_config_validation.py
- [[.test_pii_enabled()]] - code - gateway/tests/test_config_validation.py
- [[.test_pii_enabled()_1]] - code - gateway/tests/test_config_validation.py
- [[.test_pii_engine_presidio()]] - code - gateway/tests/test_config_validation.py
- [[.test_prompt_guard_enabled()]] - code - gateway/tests/test_config_validation.py
- [[.test_rootless()]] - code - gateway/tests/test_config_validation.py
- [[.test_ssh_requires_approval()]] - code - gateway/tests/test_config_validation.py
- [[.test_ssh_requires_approval()_1]] - code - gateway/tests/test_config_validation.py
- [[.test_tailscale_enabled()]] - code - gateway/tests/test_config_validation.py
- [[.test_telemetry_disabled()]] - code - gateway/tests/test_config_validation.py
- [[.test_trust_manager_enabled()]] - code - gateway/tests/test_config_validation.py
- [[Lifespan filter should suppress repeated malformed HTTP warning noise.]] - rationale - gateway/tests/test_config_validation.py
- [[Parse a .env file into a dict (ignoring comments and blanks).]] - rationale - gateway/tests/test_config_validation.py
- [[Path_30]] - code - gateway/tests/test_config_validation.py
- [[Suppress noisy uvicorn warning spam for malformed probe traffic.]] - rationale - gateway/ingest_api/lifespan.py
- [[TestAllExampleConfigsExist]] - code - gateway/tests/test_config_validation.py
- [[TestMinimalConfig]] - code - gateway/tests/test_config_validation.py
- [[TestParanoidConfig]] - code - gateway/tests/test_config_validation.py
- [[TestRecommendedConfig]] - code - gateway/tests/test_config_validation.py
- [[Verify all referenced example configs exist.]] - rationale - gateway/tests/test_config_validation.py
- [[_DropInvalidHTTPRequestFilter]] - code - gateway/ingest_api/lifespan.py
- [[_parse_env_file()]] - code - gateway/tests/test_config_validation.py
- [[minimal.env should have reasonable defaults.]] - rationale - gateway/tests/test_config_validation.py
- [[paranoid.env should enable ALL security features.]] - rationale - gateway/tests/test_config_validation.py
- [[recommended.env should balance security and usability.]] - rationale - gateway/tests/test_config_validation.py
- [[test_config_validation.py]] - code - gateway/tests/test_config_validation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/DraftEntry
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 6 edges to [[_COMMUNITY_test_scorecard_integrity.py]]
- 3 edges to [[_COMMUNITY_hermesskillsi-bsREADME]]
- 2 edges to [[_COMMUNITY_MiddlewareManager]]
- 2 edges to [[_COMMUNITY_TestEgressTelegramNotify]]
- 1 edge to [[_COMMUNITY_Canvas Skill]]
- 1 edge to [[_COMMUNITY_test_trust_manager.py]]
- 1 edge to [[_COMMUNITY__make_cve()]]
- 1 edge to [[_COMMUNITY_SOCWebSocketHandler]]
- 1 edge to [[_COMMUNITY_KeyVaultConfig]]

## Top bridge nodes
- [[_DropInvalidHTTPRequestFilter]] - degree 15, connects to 8 communities
- [[test_config_validation.py]] - degree 9, connects to 3 communities
- [[TestParanoidConfig]] - degree 23, connects to 2 communities
- [[TestRecommendedConfig]] - degree 10, connects to 2 communities
- [[TestMinimalConfig]] - degree 9, connects to 2 communities