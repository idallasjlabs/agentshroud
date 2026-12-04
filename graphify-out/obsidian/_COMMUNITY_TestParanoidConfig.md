---
type: community
members: 51
---

# TestParanoidConfig

**Members:** 51 nodes

## Members
- [[dot-config()]] - code - gateway/tests/test_config_validation.py
- [[dot-config()_1]] - code - gateway/tests/test_config_validation.py
- [[dot-config()_2]] - code - gateway/tests/test_config_validation.py
- [[dot-filter()]] - code - gateway/ingest_api/lifespan.py
- [[dot-test_approval_queue_enabled()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_approval_queue_enabled()_1]] - code - gateway/tests/test_config_validation.py
- [[dot-test_container_hardening()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_drift_detector_enabled()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_egress_filter_enabled()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_encrypted_store_enabled()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_extensive_approval_actions()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_file_exists()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_has_auth_token()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_has_auth_token_placeholder()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_has_gateway_bind()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_has_gateway_port()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_has_log_level()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_has_memory_limit()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_has_seccomp_profile()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_kill_switch_enabled()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_kill_switch_enabled()_1]] - code - gateway/tests/test_config_validation.py
- [[dot-test_lifespan_uvicorn_warning_filter_drops_invalid_http_noise()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_long_retention()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_pii_enabled()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_pii_enabled()_1]] - code - gateway/tests/test_config_validation.py
- [[dot-test_pii_engine_presidio()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_prompt_guard_enabled()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_rootless()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_ssh_requires_approval()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_ssh_requires_approval()_1]] - code - gateway/tests/test_config_validation.py
- [[dot-test_tailscale_enabled()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_telemetry_disabled()]] - code - gateway/tests/test_config_validation.py
- [[dot-test_trust_manager_enabled()]] - code - gateway/tests/test_config_validation.py
- [[Lifespan filter should suppress repeated malformed HTTP warning noise.]] - rationale - gateway/tests/test_config_validation.py
- [[LogRecord]] - code
- [[Parse a .env file into a dict (ignoring comments and blanks).]] - rationale - gateway/tests/test_config_validation.py
- [[Path_29]] - code
- [[Suppress noisy uvicorn warning spam for malformed probe traffic.]] - rationale - gateway/ingest_api/lifespan.py
- [[TestAllExampleConfigsExist]] - code - gateway/tests/test_config_validation.py
- [[TestMinimalConfig]] - code - gateway/tests/test_config_validation.py
- [[TestParanoidConfig]] - code - gateway/tests/test_config_validation.py
- [[TestRecommendedConfig]] - code - gateway/tests/test_config_validation.py
- [[Verify all referenced example configs exist.]] - rationale - gateway/tests/test_config_validation.py
- [[_DropInvalidHTTPRequestFilter]] - code - gateway/ingest_api/lifespan.py
- [[_parse_env_file()]] - code - gateway/tests/test_config_validation.py
- [[fixture_47]] - code
- [[minimal.env should have reasonable defaults.]] - rationale - gateway/tests/test_config_validation.py
- [[parametrize_13]] - code
- [[paranoid.env should enable ALL security features.]] - rationale - gateway/tests/test_config_validation.py
- [[recommended.env should balance security and usability.]] - rationale - gateway/tests/test_config_validation.py
- [[test_config_validation.py]] - code - gateway/tests/test_config_validation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestParanoidConfig
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_TestConfigValidation]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_ForwardRequest]]
- 1 edge to [[_COMMUNITY_GatewayConfig]]

## Top bridge nodes
- [[test_config_validation.py]] - degree 9, connects to 3 communities
- [[_DropInvalidHTTPRequestFilter]] - degree 6, connects to 1 community
- [[dot-test_lifespan_uvicorn_warning_filter_drops_invalid_http_noise()]] - degree 3, connects to 1 community
