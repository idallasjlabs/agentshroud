---
source_file: "gateway/security/oauth_security.py"
type: "code"
community: "Community 105"
location: "L52"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_105
---

# OAuthSecurityValidator

## Connections
- [[.__init__()_39]] - `calls` [EXTRACTED]
- [[.__init__()_56]] - `calls` [EXTRACTED]
- [[.__init__()_200]] - `method` [EXTRACTED]
- [[.check_state_reuse()]] - `method` [EXTRACTED]
- [[.create_consent_cookie()]] - `method` [EXTRACTED]
- [[.record_state_used()]] - `method` [EXTRACTED]
- [[.register_known_shared_ids()]] - `method` [EXTRACTED]
- [[.test_cookie_custom_max_age_expires_sooner()]] - `calls` [INFERRED]
- [[.test_http_rejected()]] - `calls` [INFERRED]
- [[.validate_consent_cookie()]] - `method` [EXTRACTED]
- [[.validate_redirect_uri()]] - `method` [EXTRACTED]
- [[.validate_request()]] - `method` [EXTRACTED]
- [[.verify_pkce()]] - `method` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[TestConsentCookieBinding]] - `uses` [INFERRED]
- [[TestRedirectURI]] - `uses` [INFERRED]
- [[WebProxy]] - `uses` [INFERRED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[oauth_security.py_2]] - `contains` [EXTRACTED]
- [[validator()]] - `uses` [INFERRED]
- [[web_proxy.py_2]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_105