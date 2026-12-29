---
type: community
members: 28
---

# OpenClaw Management Scripts

**Members:** 28 nodes

## Members
- [[delivery_resume_offset()]] - code - firmware/voice-terminal/main/playback_logic.h
- [[delivery_track_sent_ok()]] - code - firmware/voice-terminal/main/playback_logic.h
- [[face_set_state()]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[face_state_t]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[main()_6]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[playback_gate_should_open()]] - code - firmware/voice-terminal/main/playback_logic.h
- [[playback_logic.h]] - code - firmware/voice-terminal/main/playback_logic.h
- [[playback_step()]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[reset_all()]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[test_drain_clears_playing_and_returns_idle()]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[test_drain_keeps_face_off_idle_when_retriggered()]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[test_gate_open_sets_speaking_and_tts_playing()]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[test_gate_opens_on_20s_age()]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[test_gate_opens_on_768kb_cap()]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[test_gate_opens_on_reply_complete()]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[test_gate_stays_closed_before_any_cap()]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[test_gate_stays_closed_leaves_state_idle()]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[test_playback_state.c]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[test_resume_offset_first_attempt_is_zero()]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[test_resume_offset_rewinds_8kb()]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[test_track_sent_ok_is_monotonic()]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[tts_task()]] - code - firmware/voice-terminal/main/app_main.c
- [[vt_agent_count()_1]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[vt_remote_log()_1]] - code - firmware/voice-terminal/test/test_playback_state/test_playback_state.c
- [[wakeword_set_tts_playing()]] - code - firmware/voice-terminal/main/wakeword.c
- [[wakeword_tts_playing()]] - code - firmware/voice-terminal/main/wakeword.c
- [[wakeword_tts_stop_clear()]] - code - firmware/voice-terminal/main/wakeword.c
- [[wakeword_tts_stop_requested()]] - code - firmware/voice-terminal/main/wakeword.c

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/OpenClaw_Management_Scripts
SORT file.name ASC
```

## Connections to other communities
- 11 edges to [[_COMMUNITY_test_jira_dev_ticket.py]]
- 8 edges to [[_COMMUNITY_gateway service (prod, sole egress point, 75-mod]]
- 3 edges to [[_COMMUNITY_Step-by-Step Deployment]]
- 1 edge to [[_COMMUNITY_TestAuth]]

## Top bridge nodes
- [[wakeword_tts_playing()]] - degree 8, connects to 3 communities
- [[tts_task()]] - degree 9, connects to 2 communities
- [[wakeword_tts_stop_requested()]] - degree 6, connects to 2 communities
- [[test_playback_state.c]] - degree 18, connects to 1 community
- [[playback_step()]] - degree 10, connects to 1 community