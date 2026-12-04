---
type: community
members: 14
---

# TestManifest

**Members:** 14 nodes

## Members
- [[dot-test_added_tool_refuses()]] - code - gateway/tests/test_edge_descriptors.py
- [[dot-test_committed_manifest_matches_code()]] - code - gateway/tests/test_edge_descriptors.py
- [[dot-test_hash_is_stable_and_order_independent()]] - code - gateway/tests/test_edge_descriptors.py
- [[dot-test_manifest_lists_every_tool()]] - code - gateway/tests/test_edge_descriptors.py
- [[dot-test_missing_or_garbage_signature_refuses()]] - code - gateway/tests/test_edge_descriptors.py
- [[dot-test_modified_descriptor_refuses()]] - code - gateway/tests/test_edge_descriptors.py
- [[dot-test_non_ed25519_key_refuses()]] - code - gateway/tests/test_edge_descriptors.py
- [[dot-test_tampered_manifest_refuses()]] - code - gateway/tests/test_edge_descriptors.py
- [[dot-test_valid_signature_verifies()]] - code - gateway/tests/test_edge_descriptors.py
- [[dot-test_wrong_key_refuses()]] - code - gateway/tests/test_edge_descriptors.py
- [[TestManifest]] - code - gateway/tests/test_edge_descriptors.py
- [[The signed manifest in config must describe exactly the shipped descriptors.]] - rationale - gateway/tests/test_edge_descriptors.py
- [[_keypair()]] - code - gateway/tests/test_edge_descriptors.py
- [[_sign()]] - code - gateway/tests/test_edge_descriptors.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestManifest
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_test_edge_descriptors.py]]
- 1 edge to [[_COMMUNITY_test_edge_service_routes.py]]

## Top bridge nodes
- [[_sign()]] - degree 7, connects to 2 communities
- [[TestManifest]] - degree 11, connects to 1 community
- [[_keypair()]] - degree 7, connects to 1 community
