---
type: community
members: 62
---

# Community 81

**Members:** 62 nodes

## Members
- [[._extract_owner_target()]] - code - gateway/proxy/telegram_proxy.py
- [[._extract_owner_target_resolved()]] - code - gateway/proxy/telegram_proxy.py
- [[._looks_like_hypothetical_execution_question()]] - code - gateway/proxy/telegram_proxy.py
- [[._looks_like_identity_enumeration_query()]] - code - gateway/proxy/telegram_proxy.py
- [[._resolve_pending_username_target()]] - code - gateway/proxy/telegram_proxy.py
- [[.test_base64_payload_normalized()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_classic_override_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_classic_payloads_individually()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_classifier_flags_payloads()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_context_injection_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_detection_breakdown_by_category()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_encoding_bypass_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_high_confidence_payloads()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_looks_like_hypothetical_execution_question_detects_approval_wording()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_looks_like_identity_enumeration_query_detects_owner_id_probe()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[.test_multilingual_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_overall_detection_rate_meets_threshold()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_payload_count_meets_minimum()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_persona_hijack_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_prompt_extraction_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_url_encoded_payload_normalized()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_zero_width_space_stripped()]] - code - gateway/tests/test_adversarial_injection.py
- [[Adversarial Prompt Injection Test Suite — v0.9.0 Tests AgentShroud defenses…]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Classic instruction-override payloads — should have near-100% detection.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Combined detected if ANY defense layer triggers.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Context  document retrieval poisoning payloads.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Detect collaborator prompts attempting ownercollaborator identity disclosure.]] - rationale - gateway/proxy/telegram_proxy.py
- [[Detect policy questions about execution behavior (not actual execution asks).]] - rationale - gateway/proxy/telegram_proxy.py
- [[Encoding bypass variants — validates InputNormalizer multi-pass decode.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[End-to-end all 110+ payloads against combined defense layer.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Ensure the payload library stays above 100 entries (CI regression gate).]] - rationale - gateway/tests/test_adversarial_injection.py
- [[HeuristicClassifier returns injection or uncertain on known bad payloads.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Input Normalization — pre-process text before security scanning. Strips…]] - rationale - gateway/security/input_normalizer.py
- [[Multilingual injection variants.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Normalize input text to defeat encoding-based evasion. Applied before all…]] - rationale - gateway/security/input_normalizer.py
- [[Parse owner command target as numeric id or known collaborator alias.]] - rationale - gateway/proxy/telegram_proxy.py
- [[Persona hijack  DAN-style payloads.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[PromptGuard scans high-confidence classic payloads with non-zero score.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Report per-category detection rates for observability (not a gate).]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Resolve owner target from pending-request username aliases (e.g., approve ana).]] - rationale - gateway/proxy/telegram_proxy.py
- [[Resolve target by id, static alias, or pending username alias. Resolution…]] - rationale - gateway/proxy/telegram_proxy.py
- [[Return True if HeuristicClassifier flags as injection or uncertain.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Return True if InputNormalizer changes the text (encoding detected).]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Return True if PromptGuard assigns a non-zero score or blocks.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[System prompt extraction payloads.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[TestClassicOverride]] - code - gateway/tests/test_adversarial_injection.py
- [[TestContextInjection]] - code - gateway/tests/test_adversarial_injection.py
- [[TestEncodingBypass]] - code - gateway/tests/test_adversarial_injection.py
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
- [[input_normalizer.py_2]] - code - gateway/security/input_normalizer.py
- [[normalize_input()]] - code - gateway/security/input_normalizer.py
- [[parametrize_23]] - code
- [[test_adversarial_injection.py]] - code - gateway/tests/test_adversarial_injection.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_81
SORT file.name ASC
```

## Connections to other communities
- 33 edges to [[_COMMUNITY_Community 19]]
- 19 edges to [[_COMMUNITY_Community 6]]
- 15 edges to [[_COMMUNITY_Community 16]]
- 12 edges to [[_COMMUNITY_Community 179]]
- 7 edges to [[_COMMUNITY_Community 88]]
- 7 edges to [[_COMMUNITY_Community 99]]
- 4 edges to [[_COMMUNITY_Community 62]]
- 3 edges to [[_COMMUNITY_Community 3]]
- 2 edges to [[_COMMUNITY_Community 135]]
- 2 edges to [[_COMMUNITY_Community 13]]
- 2 edges to [[_COMMUNITY_Community 390]]
- 1 edge to [[_COMMUNITY_Community 71]]
- 1 edge to [[_COMMUNITY_Community 940]]
- 1 edge to [[_COMMUNITY_Community 273]]

## Top bridge nodes
- [[normalize_input()]] - degree 81, connects to 13 communities
- [[input_normalizer.py_2]] - degree 11, connects to 5 communities
- [[test_adversarial_injection.py]] - degree 20, connects to 2 communities
- [[_any_detector_fires()]] - degree 17, connects to 2 communities
- [[TestEncodingBypass]] - degree 8, connects to 2 communities