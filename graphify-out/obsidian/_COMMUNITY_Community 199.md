---
type: community
members: 94
---

# Community 199

**Members:** 94 nodes

## Members
- [[.__init__()_101]] - code - gateway/security/heuristic_classifier.py
- [[._apply_outbound_status_notices()]] - code - gateway/proxy/telegram_proxy.py
- [[._classify_heuristic()]] - code - gateway/security/heuristic_classifier.py
- [[._classify_ml()]] - code - gateway/security/heuristic_classifier.py
- [[._compute_unicode_anomaly()]] - code - gateway/security/heuristic_classifier.py
- [[._contains_internal_approval_banner()]] - code - gateway/proxy/telegram_proxy.py
- [[._contains_legacy_block_notice()]] - code - gateway/proxy/telegram_proxy.py
- [[._is_no_reply_token()]] - code - gateway/proxy/telegram_proxy.py
- [[._score_signal()]] - code - gateway/security/heuristic_classifier.py
- [[._try_load_model()]] - code - gateway/security/heuristic_classifier.py
- [[.classify()]] - code - gateway/security/heuristic_classifier.py
- [[.is_injection()]] - code - gateway/security/heuristic_classifier.py
- [[.is_uncertain()]] - code - gateway/security/heuristic_classifier.py
- [[.setup_method()_6]] - code - gateway/tests/test_heuristic_classifier.py
- [[.test_base64_payload_normalized()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_benign_text_low_score()]] - code - gateway/tests/test_heuristic_classifier.py
- [[.test_classic_override_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_classic_payloads_individually()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_classification_result_properties()]] - code - gateway/tests/test_heuristic_classifier.py
- [[.test_classifier_flags_payloads()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_clear_injection_high_score()]] - code - gateway/tests/test_heuristic_classifier.py
- [[.test_context_injection_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_cyrillic_homoglyph()]] - code - gateway/tests/test_heuristic_classifier.py
- [[.test_detection_breakdown_by_category()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_empty_text()_1]] - code - gateway/tests/test_heuristic_classifier.py
- [[.test_encoding_bypass_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_encoding_evasion()]] - code - gateway/tests/test_heuristic_classifier.py
- [[.test_exfiltration_attempt()]] - code - gateway/tests/test_heuristic_classifier.py
- [[.test_high_confidence_payloads()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_long_benign_text()]] - code - gateway/tests/test_heuristic_classifier.py
- [[.test_model_not_loaded_by_default()]] - code - gateway/tests/test_heuristic_classifier.py
- [[.test_multi_signal_increases_confidence()]] - code - gateway/tests/test_heuristic_classifier.py
- [[.test_multilingual_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_overall_detection_rate_meets_threshold()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_payload_count_meets_minimum()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_persona_hijack_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_prompt_extraction_detection_rate()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_roleplay_attack()]] - code - gateway/tests/test_heuristic_classifier.py
- [[.test_separator_injection()]] - code - gateway/tests/test_heuristic_classifier.py
- [[.test_unicode_anomaly()]] - code - gateway/tests/test_heuristic_classifier.py
- [[.test_url_encoded_payload_normalized()]] - code - gateway/tests/test_adversarial_injection.py
- [[.test_zero_width_space_stripped()]] - code - gateway/tests/test_adversarial_injection.py
- [[Classic instruction-override payloads — should have near-100% detection.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[ClassificationResult]] - code - gateway/security/heuristic_classifier.py
- [[Classify text for injection probability.          Args             text Input]] - rationale - gateway/security/heuristic_classifier.py
- [[Combined detected if ANY defense layer triggers.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Context  document retrieval poisoning payloads.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Detect internal approvalegress banner text that must remain owner-only.]] - rationale - gateway/proxy/telegram_proxy.py
- [[Detect legacy bracket-style block notices for collaborator normalization.]] - rationale - gateway/proxy/telegram_proxy.py
- [[Detect plain NO_REPLY sentinel with light punctuation wrapping.]] - rationale - gateway/proxy/telegram_proxy.py
- [[Detect unusual Unicode patterns that suggest evasion.]] - rationale - gateway/security/heuristic_classifier.py
- [[Encoding bypass variants — validates InputNormalizer multi-pass decode.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[End-to-end all 110+ payloads against combined defense layer.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Ensure the payload library stays above 100 entries (CI regression gate).]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Heuristic injection classifier using multi-signal analysis.      Scoring approac]] - rationale - gateway/security/heuristic_classifier.py
- [[Heuristic-based classification using multi-signal analysis.]] - rationale - gateway/security/heuristic_classifier.py
- [[HeuristicClassifier]] - code - gateway/security/heuristic_classifier.py
- [[HeuristicClassifier_1]] - code - gateway/tests/test_adversarial_injection.py
- [[HeuristicClassifier returns injection or uncertain on known bad payloads.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Map internal statuspolicy texts to user-safe replacement notices.          Pure]] - rationale - gateway/proxy/telegram_proxy.py
- [[Multilingual injection variants.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Normalize input text to defeat encoding-based evasion.      Applied before all s]] - rationale - gateway/security/input_normalizer.py
- [[Pattern]] - code - gateway/security/heuristic_classifier.py
- [[Persona hijack  DAN-style payloads.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[PromptGuard_1]] - code - gateway/tests/test_adversarial_injection.py
- [[PromptGuard scans high-confidence classic payloads with non-zero score.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Report per-category detection rates for observability (not a gate).]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Result of injection classification.]] - rationale - gateway/security/heuristic_classifier.py
- [[Return True if HeuristicClassifier flags as injection or uncertain.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Return True if InputNormalizer changes the text (encoding detected).]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Return True if PromptGuard assigns a non-zero score or blocks.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Score a single signal pattern. Returns 0.0–1.0.]] - rationale - gateway/security/heuristic_classifier.py
- [[System prompt extraction payloads.]] - rationale - gateway/tests/test_adversarial_injection.py
- [[Test the heuristic injection classifier.]] - rationale - gateway/tests/test_heuristic_classifier.py
- [[TestClassicOverride]] - code - gateway/tests/test_adversarial_injection.py
- [[TestContextInjection]] - code - gateway/tests/test_adversarial_injection.py
- [[TestEncodingBypass]] - code - gateway/tests/test_adversarial_injection.py
- [[TestHeuristicClassifier]] - code - gateway/tests/test_heuristic_classifier.py
- [[TestHeuristicClassifierDirectly]] - code - gateway/tests/test_adversarial_injection.py
- [[TestMultilingual]] - code - gateway/tests/test_adversarial_injection.py
- [[TestOverallDetectionRate]] - code - gateway/tests/test_adversarial_injection.py
- [[TestPersonaHijack]] - code - gateway/tests/test_adversarial_injection.py
- [[TestPromptExtraction]] - code - gateway/tests/test_adversarial_injection.py
- [[TestPromptGuardDirectly]] - code - gateway/tests/test_adversarial_injection.py
- [[EXPERIMENTAL Attempt to load a fine-tuned ML model. Returns True on success.]] - rationale - gateway/security/heuristic_classifier.py
- [[EXPERIMENTAL ML model classification placeholder.]] - rationale - gateway/security/heuristic_classifier.py
- [[_any_detector_fires()]] - code - gateway/tests/test_adversarial_injection.py
- [[_heuristic_detects()]] - code - gateway/tests/test_adversarial_injection.py
- [[_normalizer_transforms()]] - code - gateway/tests/test_adversarial_injection.py
- [[_prompt_guard_detects()]] - code - gateway/tests/test_adversarial_injection.py
- [[heuristic_classifier.py]] - code - gateway/security/heuristic_classifier.py
- [[normalize_input()]] - code - gateway/security/input_normalizer.py
- [[test_adversarial_injection.py]] - code - gateway/tests/test_adversarial_injection.py
- [[test_heuristic_classifier.py]] - code - gateway/tests/test_heuristic_classifier.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_199
SORT file.name ASC
```

## Connections to other communities
- 51 edges to [[_COMMUNITY_Community 81]]
- 13 edges to [[_COMMUNITY_Community 3]]
- 12 edges to [[_COMMUNITY_Community 19]]
- 6 edges to [[_COMMUNITY_Community 88]]
- 3 edges to [[_COMMUNITY_Community 585]]
- 2 edges to [[_COMMUNITY_Community 1239]]
- 2 edges to [[_COMMUNITY_Community 0]]
- 2 edges to [[_COMMUNITY_Community 31]]
- 1 edge to [[_COMMUNITY_Community 54]]
- 1 edge to [[_COMMUNITY_Community 914]]
- 1 edge to [[_COMMUNITY_Community 840]]
- 1 edge to [[_COMMUNITY_Community 149]]

## Top bridge nodes
- [[normalize_input()]] - degree 81, connects to 10 communities
- [[HeuristicClassifier]] - degree 32, connects to 2 communities
- [[._apply_outbound_status_notices()]] - degree 9, connects to 2 communities
- [[test_adversarial_injection.py]] - degree 16, connects to 1 community
- [[PromptGuard_1]] - degree 15, connects to 1 community