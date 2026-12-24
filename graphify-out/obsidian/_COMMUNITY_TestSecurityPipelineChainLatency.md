---
type: community
members: 24
---

# TestSecurityPipelineChainLatency

**Members:** 24 nodes

## Members
- [[dot-pipeline()_1]] - code - gateway/tests/test_performance.py
- [[dot-test_1000_entries_under_5s()]] - code - gateway/tests/test_performance.py
- [[dot-test_1000_messages_under_10s()]] - code - gateway/tests/test_performance.py
- [[dot-test_100_inbound_messages_under_5s()]] - code - gateway/tests/test_performance.py
- [[dot-test_100_outbound_messages_under_5s()]] - code - gateway/tests/test_performance.py
- [[dot-test_pii_detection_accuracy_at_scale()]] - code - gateway/tests/test_performance.py
- [[dot-test_pii_inbound_latency()]] - code - gateway/tests/test_performance.py
- [[dot-test_query_after_1000_entries()]] - code - gateway/tests/test_performance.py
- [[dot-test_single_inbound_under_200ms()]] - code - gateway/tests/test_performance.py
- [[dot-test_single_outbound_under_200ms()]] - code - gateway/tests/test_performance.py
- [[dot-test_write_baseline_json()]] - code - gateway/tests/test_performance.py
- [[100 messages through process_inbound in under 5 seconds.]] - rationale - gateway/tests/test_performance.py
- [[100 messages through process_outbound in under 5 seconds.]] - rationale - gateway/tests/test_performance.py
- [[PII-laden messages through inbound pipeline — verify redaction + timing.]] - rationale - gateway/tests/test_performance.py
- [[Process 1000 mixed messages in under 10 seconds.]] - rationale - gateway/tests/test_performance.py
- [[Query performance after 1000 entries.]] - rationale - gateway/tests/test_performance.py
- [[Run standard benchmarks and write results to .benchmarksbaseline-v1.0.0.json.]] - rationale - gateway/tests/test_performance.py
- [[SecurityPipeline.process_inboundoutbound latency via the real pipeline class.]] - rationale - gateway/tests/test_performance.py
- [[Single message through SecurityPipeline.process_inbound  200ms.]] - rationale - gateway/tests/test_performance.py
- [[Single message through SecurityPipeline.process_outbound  200ms.]] - rationale - gateway/tests/test_performance.py
- [[TestSecurityPipelineChainLatency]] - code - gateway/tests/test_performance.py
- [[Verify detection accuracy doesn't degrade at scale.]] - rationale - gateway/tests/test_performance.py
- [[Write 1000 audit entries in under 5 seconds.]] - rationale - gateway/tests/test_performance.py
- [[asyncio_68]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestSecurityPipelineChainLatency
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_PIIConfig]]
- 4 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 3 edges to [[_COMMUNITY_TrustManager]]
- 3 edges to [[_COMMUNITY_PromptGuard]]
- 2 edges to [[_COMMUNITY_SecurityPipeline]]

## Top bridge nodes
- [[TestSecurityPipelineChainLatency]] - degree 13, connects to 5 communities
- [[dot-pipeline()_1]] - degree 7, connects to 5 communities
- [[dot-test_write_baseline_json()]] - degree 5, connects to 3 communities
- [[asyncio_68]] - degree 11, connects to 1 community
- [[dot-test_1000_entries_under_5s()]] - degree 3, connects to 1 community
