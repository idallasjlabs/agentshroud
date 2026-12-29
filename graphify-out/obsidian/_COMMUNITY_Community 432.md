---
type: community
members: 30
---

# Community 432

**Members:** 30 nodes

## Members
- [[.test_empty_payload_returns_200()]] - code - gateway/tests/test_channel_ownership.py
- [[.test_non_json_body_returns_200()]] - code - gateway/tests/test_channel_ownership.py
- [[.test_owner_recipient_body_preserved()]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[.test_passthrough_status_without_pipeline()]] - code - gateway/tests/test_channel_ownership.py
- [[.test_requires_auth()]] - code - gateway/tests/test_channel_ownership.py
- [[.test_response_has_status_field()]] - code - gateway/tests/test_channel_ownership.py
- [[.test_send_owner_endpoint_also_bypasses_pii()]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[.test_unknown_recipient_body_still_scrubbed()]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[.test_valid_payload_returns_200()]] - code - gateway/tests/test_channel_ownership.py
- [[emailsend-owner delegates to email_send and also skips PII for the owner.]] - rationale - gateway/tests/test_email_owner_bypasses_pii.py
- [[Auth dependency that uses the app state config._2]] - rationale - gateway/ingest_api/routes/forward.py
- [[Authentication dependency for protected endpoints]] - rationale - gateway/ingest_api/main.py
- [[Empty payload is handled gracefully (skipped, not error).]] - rationale - gateway/tests/test_channel_ownership.py
- [[Endpoint returns 401 without auth override.]] - rationale - gateway/tests/test_channel_ownership.py
- [[Malformed body is handled defensively (empty dict fallback).]] - rationale - gateway/tests/test_channel_ownership.py
- [[Owner-allowlisted recipient receives body verbatim; pii_redacted=False.]] - rationale - gateway/tests/test_email_owner_bypasses_pii.py
- [[Response always includes a 'status' field.]] - rationale - gateway/tests/test_channel_ownership.py
- [[Standard Telegram message payload is accepted.]] - rationale - gateway/tests/test_channel_ownership.py
- [[TestOwnerEmailBypassesPii]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[TestTelegramWebhook]] - code - gateway/tests/test_channel_ownership.py
- [[Unknown recipient's body is PII-scrubbed before approval queue submission.]] - rationale - gateway/tests/test_email_owner_bypasses_pii.py
- [[Without a pipeline configured, status is passthrough (not error).]] - rationale - gateway/tests/test_channel_ownership.py
- [[auth_dep()]] - code - gateway/ingest_api/main.py
- [[auth_dep()_3]] - code - gateway/ingest_api/routes/forward.py
- [[bypass_auth()]] - code - gateway/tests/test_channel_ownership.py
- [[bypass_auth()_1]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[client()_2]] - code - gateway/tests/test_channel_ownership.py
- [[client()_7]] - code - gateway/tests/test_email_owner_bypasses_pii.py
- [[test_channel_ownership.py]] - code - gateway/tests/test_channel_ownership.py
- [[test_email_owner_bypasses_pii.py]] - code - gateway/tests/test_email_owner_bypasses_pii.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_432
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_Community 15]]
- 2 edges to [[_COMMUNITY_Community 1310]]
- 2 edges to [[_COMMUNITY_Community 8]]
- 2 edges to [[_COMMUNITY_Community 93]]
- 2 edges to [[_COMMUNITY_Community 373]]
- 1 edge to [[_COMMUNITY_Community 0]]
- 1 edge to [[_COMMUNITY_Community 100]]
- 1 edge to [[_COMMUNITY_Community 207]]
- 1 edge to [[_COMMUNITY_Community 44]]
- 1 edge to [[_COMMUNITY_Community 303]]
- 1 edge to [[_COMMUNITY_Community 484]]

## Top bridge nodes
- [[auth_dep()]] - degree 11, connects to 8 communities
- [[auth_dep()_3]] - degree 8, connects to 4 communities
- [[test_channel_ownership.py]] - degree 6, connects to 1 community
- [[.test_owner_recipient_body_preserved()]] - degree 3, connects to 1 community
- [[.test_send_owner_endpoint_also_bypasses_pii()]] - degree 3, connects to 1 community