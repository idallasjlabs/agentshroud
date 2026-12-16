---
type: community
members: 32
---

# _h

**Members:** 32 nodes

## Members
- [[dot-_one()]] - code - gateway/inbound_edge/store.py
- [[dot-add_client()]] - code - gateway/inbound_edge/store.py
- [[dot-add_ticket()]] - code - gateway/inbound_edge/store.py
- [[dot-approval_for_ticket()]] - code - gateway/inbound_edge/store.py
- [[dot-consume_enrollment()]] - code - gateway/inbound_edge/store.py
- [[dot-get_client()_2]] - code - gateway/inbound_edge/store.py
- [[dot-has_jti()]] - code - gateway/inbound_edge/store.py
- [[dot-jti_issued()]] - code - gateway/inbound_edge/store.py
- [[dot-killed_reason()]] - code - gateway/inbound_edge/store.py
- [[dot-list_clients()]] - code - gateway/inbound_edge/store.py
- [[dot-list_kills()]] - code - gateway/inbound_edge/store.py
- [[dot-open_approval_for()]] - code - gateway/inbound_edge/store.py
- [[dot-open_enrollment()]] - code - gateway/inbound_edge/store.py
- [[dot-peek_code()]] - code - gateway/inbound_edge/store.py
- [[dot-peek_pending()]] - code - gateway/inbound_edge/store.py
- [[dot-peek_refresh()]] - code - gateway/inbound_edge/store.py
- [[dot-put_code()]] - code - gateway/inbound_edge/store.py
- [[dot-put_pending()]] - code - gateway/inbound_edge/store.py
- [[dot-put_refresh()]] - code - gateway/inbound_edge/store.py
- [[dot-revoke_refresh_family()]] - code - gateway/inbound_edge/store.py
- [[dot-rotate_refresh()]] - code - gateway/inbound_edge/store.py
- [[dot-take_code()]] - code - gateway/inbound_edge/store.py
- [[dot-take_pending()]] - code - gateway/inbound_edge/store.py
- [[Any_71]] - code
- [[Consume a refresh token. Reuse of a consumed token revokes its family.]] - rationale - gateway/inbound_edge/store.py
- [[Mint a one-time code the owner types on the consent page. Returned once.]] - rationale - gateway/inbound_edge/store.py
- [[RFC 7009 revocation of a refresh token kills its whole family.]] - rationale - gateway/inbound_edge/store.py
- [[Return and delete an unexpired code. A second call returns None.]] - rationale - gateway/inbound_edge/store.py
- [[The newest unconsumed, unexpired request_id for this idempotency key.]] - rationale - gateway/inbound_edge/store.py
- [[True exactly once for an unexpired code bound to ``vendor``; else None.]] - rationale - gateway/inbound_edge/store.py
- [[Whether ``jti`` was ever issued (and not yet purged) — guards a typo'd kill.]] - rationale - gateway/inbound_edge/store.py
- [[_h()]] - code - gateway/inbound_edge/store.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_h
SORT file.name ASC
```

## Connections to other communities
- 24 edges to [[_COMMUNITY_EdgeStore]]

## Top bridge nodes
- [[_h()]] - degree 15, connects to 1 community
- [[dot-_one()]] - degree 12, connects to 1 community
- [[dot-rotate_refresh()]] - degree 6, connects to 1 community
- [[dot-peek_code()]] - degree 5, connects to 1 community
- [[dot-peek_pending()]] - degree 5, connects to 1 community
