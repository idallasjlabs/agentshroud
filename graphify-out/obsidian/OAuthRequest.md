---
source_file: "gateway/security/oauth_security.py"
type: "code"
community: "Community 105"
location: "L44"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/Community_105
---

# OAuthRequest

## Connections
- [[.test_empty_client_id_rejected()]] - `calls` [INFERRED]
- [[.test_empty_state_rejected()]] - `calls` [INFERRED]
- [[.test_pkce_plain_rejected_when_s256_required()]] - `calls` [INFERRED]
- [[.test_pkce_required_missing_challenge()]] - `calls` [INFERRED]
- [[.test_pkce_s256_accepted()]] - `calls` [INFERRED]
- [[.test_short_state_rejected()]] - `calls` [INFERRED]
- [[.test_state_replay_detected()]] - `calls` [INFERRED]
- [[.test_static_shared_client_id_rejected()]] - `calls` [INFERRED]
- [[.test_unique_client_id_accepted()]] - `calls` [INFERRED]
- [[.test_valid_state_accepted()]] - `calls` [INFERRED]
- [[.validate_request()]] - `references` [EXTRACTED]
- [[TestClientValidation]] - `uses` [INFERRED]
- [[TestPKCE]] - `uses` [INFERRED]
- [[TestStateValidation]] - `uses` [INFERRED]
- [[oauth_security.py_2]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/Community_105