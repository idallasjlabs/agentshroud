---
type: community
members: 28
---

# descriptors.py

**Members:** 28 nodes

## Members
- [[A correctly signed manifest in a temp dir, wired in place of the committed one.]] - rationale - gateway/tests/test_edge_service_routes.py
- [[Any_54]] - code
- [[Canonical JSON sorted keys, no insignificant whitespace, UTF-8.]] - rationale - gateway/inbound_edge/descriptors.py
- [[DescriptorIntegrityError]] - code - gateway/inbound_edge/descriptors.py
- [[Ed25519PublicKey]] - code
- [[RuntimeError]] - code
- [[The MCP ``Tool`` view of a descriptor (internal fields stripped).]] - rationale - gateway/inbound_edge/descriptors.py
- [[The served descriptors do not match the signed manifest. Refuse to start.]] - rationale - gateway/inbound_edge/descriptors.py
- [[Verify the manifest signature, then that ``descriptors`` match it exactly.…]] - rationale - gateway/inbound_edge/descriptors.py
- [[_keychain_has()]] - code - gateway/inbound_edge/descriptors.py
- [[_keychain_read()]] - code - gateway/inbound_edge/descriptors.py
- [[_keychain_store()]] - code - gateway/inbound_edge/descriptors.py
- [[_load_public_key()]] - code - gateway/inbound_edge/descriptors.py
- [[_text()]] - code - gateway/inbound_edge/descriptors.py
- [[_vault_read()]] - code - gateway/inbound_edge/descriptors.py
- [[_vault_write()]] - code - gateway/inbound_edge/descriptors.py
- [[build_manifest()]] - code - gateway/inbound_edge/descriptors.py
- [[canonical_bytes()]] - code - gateway/inbound_edge/descriptors.py
- [[descriptor_hash()]] - code - gateway/inbound_edge/descriptors.py
- [[descriptors.py]] - code - gateway/inbound_edge/descriptors.py
- [[fixture_95]] - code
- [[main()_28]] - code - gateway/inbound_edge/descriptors.py
- [[mcp_tool()]] - code - gateway/inbound_edge/descriptors.py
- [[secrets_dir()_1]] - code - gateway/tests/test_edge_service_routes.py
- [[signed_descriptors()]] - code - gateway/tests/test_edge_service_routes.py
- [[test_cli_verify_ok_and_bad_stdin()]] - code - gateway/tests/test_edge_service_routes.py
- [[test_unreadable_public_key_refuses()]] - code - gateway/tests/test_edge_service_routes.py
- [[verify_descriptors()]] - code - gateway/inbound_edge/descriptors.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/descriptorspy
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_test_edge_service_routes.py]]
- 9 edges to [[_COMMUNITY_EdgeStore]]
- 2 edges to [[_COMMUNITY_FakeKeychain]]
- 2 edges to [[_COMMUNITY_EdgeCallPipeline]]
- 1 edge to [[_COMMUNITY_facades.py]]
- 1 edge to [[_COMMUNITY_test_edge_fuzz.py]]
- 1 edge to [[_COMMUNITY_test_edge_obsidian_vault.py]]

## Top bridge nodes
- [[descriptors.py]] - degree 24, connects to 6 communities
- [[canonical_bytes()]] - degree 12, connects to 3 communities
- [[mcp_tool()]] - degree 4, connects to 2 communities
- [[secrets_dir()_1]] - degree 3, connects to 2 communities
- [[verify_descriptors()]] - degree 10, connects to 1 community
