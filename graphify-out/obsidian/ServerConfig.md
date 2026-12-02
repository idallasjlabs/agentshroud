---
source_file: "gateway/security/consent_framework.py"
type: "code"
community: "Community 456"
location: "L32"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/Community_456
---

# ServerConfig

## Connections
- [[.test_blacklisted_command_rejected()]] - `calls` [INFERRED]
- [[.test_empty_command_rejected()]] - `calls` [INFERRED]
- [[.test_env_with_path_manipulation()]] - `calls` [INFERRED]
- [[.test_env_with_secrets_in_value_warned()]] - `calls` [INFERRED]
- [[.test_known_dangerous_patterns_detected()]] - `calls` [INFERRED]
- [[.test_multiple_configs_validated()]] - `calls` [INFERRED]
- [[.test_safe_env_no_warnings()]] - `calls` [INFERRED]
- [[.test_shell_injection_backtick_detected()]] - `calls` [INFERRED]
- [[.test_shell_injection_curl_detected()]] - `calls` [INFERRED]
- [[.test_shell_injection_dollar_paren()]] - `calls` [INFERRED]
- [[.test_shell_injection_pipe_to_sh()]] - `calls` [INFERRED]
- [[.test_shell_injection_rm_rf_detected()]] - `calls` [INFERRED]
- [[.test_shell_injection_wget_detected()]] - `calls` [INFERRED]
- [[.test_valid_config_passes()]] - `calls` [INFERRED]
- [[.test_whitelisted_command_auto_approved()]] - `calls` [INFERRED]
- [[.validate_config()]] - `references` [EXTRACTED]
- [[.validate_configs()]] - `references` [EXTRACTED]
- [[TestEnvironmentValidation]] - `uses` [INFERRED]
- [[TestServerConfigValidation]] - `uses` [INFERRED]
- [[TestWhitelistBlacklist]] - `uses` [INFERRED]
- [[consent_framework.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/Community_456