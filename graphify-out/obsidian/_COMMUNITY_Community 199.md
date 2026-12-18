---
type: community
members: 42
---

# Community 199

**Members:** 42 nodes

## Members
- [[.test_base64_payload_normalized()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_classic_override_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_classic_payloads_individually()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_classifier_flags_payloads()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_context_injection_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_detection_breakdown_by_category()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_encoding_bypass_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_high_confidence_payloads()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_multilingual_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_overall_detection_rate_meets_threshold()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_payload_count_meets_minimum()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_persona_hijack_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_prompt_extraction_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[Classic instruction-override payloads — should have near-100% detection.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Combined detected if ANY defense layer triggers.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Context  document retrieval poisoning payloads.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[End-to-end all 110+ payloads against combined defense layer.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Ensure the payload library stays above 100 entries (CI regression gate).]] - rationale - gateway/tests/test_adversarial_injection.py
- [[HeuristicClassifier_1]] - code - gateway/tests/test_adversarial_injection.py
- [[HeuristicClassifier returns injection or uncertain on known bad payloads.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Multilingual injection variants.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Persona hijack  DAN-style payloads.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[PromptGuard_1]] - code - gateway/tests/test_adversarial_injection.py
- [[PromptGuard scans high-confidence classic payloads with non-zero score.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Report per-category detection rates for observability (not a gate).]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Return True if HeuristicClassifier flags as injection or uncertain.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Return True if InputNormalizer changes the text (encoding detected).]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Return True if PromptGuard assigns a non-zero score or blocks.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[System prompt extraction payloads.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[TestClassicOverride]] - code - gateway/tests/test_adversarial_injection.py
- [[TestContextInjection]] - code - gateway/tests/test_adversarial_injection.py
- [[TestHeuristicClassifierDirectly]] - code - gateway/tests/test_adversarial_injection.py
- [[TestMultilingual]] - code - gateway/tests/test_adversarial_injection.py
- [[TestOverallDetectionRate]] - code - gateway/tests/test_adversarial_injection.py
- [[TestPersonaHijack]] - code - gateway/tests/test_adversarial_injection.py
- [[TestPromptExtraction]] - code - gateway/tests/test_adversarial_injection.py
- [[TestPromptGuardDirectly]] - code - gateway/tests/test_adversarial_injection.py
- [[_any_detector_fires()]] - code - gateway/tests/test_adversarial_injection.py
- [[_heuristic_detects()]] - code - gateway/tests/test_adversarial_injection.py
- [[_normalizer_transforms()]] - code - gateway/tests/test_adversarial_injection.py
- [[_prompt_guard_detects()]] - code - gateway/tests/test_adversarial_injection.py
- [[test_adversarial_injection.py]] - code - gateway/tests/test_adversarial_injection.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_199
SORT file.name ASC
```

## Connections to other communities
- 11 edges to [[_COMMUNITY_Community 434]]
- 11 edges to [[_COMMUNITY_Community 54]]
- 9 edges to [[_COMMUNITY_Community 81]]

## Top bridge nodes
- [[test_adversarial_injection.py]] - degree 16, connects to 3 communities
- [[PromptGuard_1]] - degree 15, connects to 2 communities
- [[HeuristicClassifier_1]] - degree 15, connects to 2 communities
- [[TestOverallDetectionRate]] - degree 7, connects to 2 communities
- [[TestClassicOverride]] - degree 6, connects to 2 communities