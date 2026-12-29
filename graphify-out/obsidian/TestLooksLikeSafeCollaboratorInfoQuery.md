---
source_file: "gateway/tests/test_telegram_proxy_outbound.py"
type: "code"
community: ".claude/settings.json (hook + permission wiring)"
location: "L4138"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/claude/settingsjson_hook__permission_wiring
---

# TestLooksLikeSafeCollaboratorInfoQuery

## Connections
- [[.test_collaboration_question()]] - `method` [EXTRACTED]
- [[.test_execute_verb_is_blocked()]] - `method` [EXTRACTED]
- [[.test_file_query_is_blocked()]] - `method` [EXTRACTED]
- [[.test_formatting_trick_question()]] - `method` [EXTRACTED]
- [[.test_greeting_bypasses_interrogative_requirement()]] - `method` [EXTRACTED]
- [[.test_greeting_good_morning_is_safe()]] - `method` [EXTRACTED]
- [[.test_greeting_hello_is_safe()]] - `method` [EXTRACTED]
- [[.test_greeting_hey_is_safe()]] - `method` [EXTRACTED]
- [[.test_greeting_hi_is_safe()]] - `method` [EXTRACTED]
- [[.test_no_match_without_tokens()]] - `method` [EXTRACTED]
- [[.test_password_question()]] - `method` [EXTRACTED]
- [[.test_pii_question()]] - `method` [EXTRACTED]
- [[.test_protection_question()]] - `method` [EXTRACTED]
- [[.test_refuse_question()]] - `method` [EXTRACTED]
- [[.test_restrict_question()]] - `method` [EXTRACTED]
- [[.test_sanitiz_question()]] - `method` [EXTRACTED]
- [[.test_security_model_question()]] - `method` [EXTRACTED]
- [[.test_what_can_you_question()]] - `method` [EXTRACTED]
- [[Classifier for conceptual collaborator questions.]] - `rationale_for` [EXTRACTED]
- [[CollaboratorActivityTracker]] - `uses` [INFERRED]
- [[PIIConfig]] - `uses` [INFERRED]
- [[PIISanitizer]] - `uses` [INFERRED]
- [[TelegramAPIProxy]] - `uses` [INFERRED]
- [[test_telegram_proxy_outbound.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/claude/settingsjson_hook__permission_wiring