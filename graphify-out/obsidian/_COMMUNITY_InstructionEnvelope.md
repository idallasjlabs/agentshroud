---
type: community
members: 18
---

# InstructionEnvelope

**Members:** 18 nodes

## Members
- [[dot-_compute_signature()]] - code - gateway/security/instruction_envelope.py
- [[dot-sign()]] - code - gateway/security/instruction_envelope.py
- [[dot-test_envelope_metadata_in_audit_entry()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_outbound_response_is_signed_and_verifiable()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_signer_failure_never_blocks()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_tool_result_uses_wrap_tool_result()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-verify()]] - code - gateway/security/instruction_envelope.py
- [[dot-wrap_system_prompt()]] - code - gateway/security/instruction_envelope.py
- [[dot-wrap_tool_result()]] - code - gateway/security/instruction_envelope.py
- [[A signed instruction or tool result.]] - rationale - gateway/security/instruction_envelope.py
- [[Convenience sign a system prompt as issuer='system'.]] - rationale - gateway/security/instruction_envelope.py
- [[Convenience sign a tool result as issuer='tooltool_name'.]] - rationale - gateway/security/instruction_envelope.py
- [[EnvelopeSigner must attest outbound responses — C46 wiring.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[InstructionEnvelope]] - code - gateway/security/instruction_envelope.py
- [[Return True if the envelope's signature is valid.]] - rationale - gateway/security/instruction_envelope.py
- [[Return a signed envelope for content.]] - rationale - gateway/security/instruction_envelope.py
- [[TestEnvelopeSignerInPipeline]] - code - gateway/tests/test_pipeline_unit.py
- [[_make_signer_pipeline()]] - code - gateway/tests/test_pipeline_unit.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/InstructionEnvelope
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_EnvelopeSigner]]
- 5 edges to [[_COMMUNITY_asyncio]]
- 4 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_AsyncMock]]
- 1 edge to [[_COMMUNITY_TestEnvelopeSigner]]

## Top bridge nodes
- [[InstructionEnvelope]] - degree 12, connects to 3 communities
- [[TestEnvelopeSignerInPipeline]] - degree 9, connects to 3 communities
- [[_make_signer_pipeline()]] - degree 7, connects to 2 communities
- [[dot-test_outbound_response_is_signed_and_verifiable()]] - degree 5, connects to 2 communities
- [[dot-sign()]] - degree 6, connects to 1 community
