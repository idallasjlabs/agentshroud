---
type: community
members: 32
---

# Community 627

**Members:** 32 nodes

## Members
- [[.test_default_collab_outbound_still_blocked_by_leakage_filter()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_default_disclosure_text()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_forward_file_download_returns_raw_body_sentinel()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_full_access_collaborator_passes_despite_middleware_block()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_full_access_collaborator_passes_despite_multi_turn_middleware_block_without_interrogative()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_full_access_disclosure_text()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_full_access_outbound_not_blocked_by_leakage_filter()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_oversized_document_update_is_dropped()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_per_user_mode_override_controls_outbound_filter()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_project_scoped_collaborator_still_blocked_by_middleware()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_proxy_request_api_path_still_json_parsed()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_proxy_request_file_download_error_returns_502()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_proxy_request_file_prefix_returns_binary_sentinel()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_within_limit_document_update_passes()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Inbound update with document.file_size  limit must be dropped (CVE-2026-32049).]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Inbound update with document.file_size within limit must pass (CVE-2026-32049).]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Middleware block must be bypassed for full_access collaborators.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[Per-user mode override is respected by the outbound filter.          A collabora]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[TestFileDownload]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[TestFullAccessMiddlewareBypass]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Tests for _forward_file_download() and proxy_request() binary path.      Regress]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[_forward_file_download returns dict with _raw_body, _content_type, _status_code.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[full_access bypass applies even when the message has no interrogative marker.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[full_access collaborator must receive the general-access disclosure message.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[full_access collaborator outbound must pass through even when leakage filter wou]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[full_access collaborators must pass through middleware and secondary pipeline bl]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[local_only collaborator must receive the restricted-scope disclosure message.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[local_only collaborators must still be blocked by the leakage filter.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[project_scoped collaborators are still blocked when middleware blocks (non-multi]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[proxy_request returns 502 sentinel when file download raises.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[proxy_request with path_prefix='file' returns _raw_body sentinel (no JSON parse]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[proxy_request without file prefix still JSON-parses the response.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_627
SORT file.name ASC
```

## Connections to other communities
- 30 edges to [[_COMMUNITY_Community 4]]
- 7 edges to [[_COMMUNITY_Community 16]]
- 2 edges to [[_COMMUNITY_Community 61]]
- 2 edges to [[_COMMUNITY_Community 278]]
- 2 edges to [[_COMMUNITY_Community 81]]

## Top bridge nodes
- [[TestFileDownload]] - degree 12, connects to 5 communities
- [[TestFullAccessMiddlewareBypass]] - degree 13, connects to 4 communities
- [[.test_oversized_document_update_is_dropped()]] - degree 6, connects to 2 communities
- [[.test_within_limit_document_update_passes()]] - degree 6, connects to 2 communities
- [[.test_full_access_collaborator_passes_despite_middleware_block()]] - degree 6, connects to 2 communities