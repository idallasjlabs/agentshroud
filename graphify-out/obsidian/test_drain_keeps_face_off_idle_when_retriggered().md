---
source_file: "firmware/voice-terminal/test/test_playback_state/test_playback_state.c"
type: "code"
community: "OpenClaw Management Scripts"
location: "L274"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/OpenClaw_Management_Scripts
---

# test_drain_keeps_face_off_idle_when_retriggered()

## Connections
- [[main()_6]] - `calls` [EXTRACTED]
- [[playback_step()]] - `calls` [EXTRACTED]
- [[reset_all()]] - `calls` [EXTRACTED]
- [[test_playback_state.c]] - `contains` [EXTRACTED]
- [[wakeword_ptt_press()]] - `calls` [INFERRED]
- [[wakeword_triggered()]] - `calls` [INFERRED]
- [[wakeword_tts_playing()]] - `calls` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/OpenClaw_Management_Scripts