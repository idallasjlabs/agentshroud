---
type: community
members: 8
---

# 12. OTA Wireless Firmware Updates

**Members:** 8 nodes

## Members
- [[_http_event_handler()]] - code - firmware/voice-terminal/main/ota.c
- [[_nvs_get_etag()]] - code - firmware/voice-terminal/main/ota.c
- [[_nvs_set_etag()]] - code - firmware/voice-terminal/main/ota.c
- [[_ws_to_https_base()]] - code - firmware/voice-terminal/main/ota.c
- [[esp_err_t_1]] - code - firmware/voice-terminal/main/ota.c
- [[esp_http_client_event_t]] - code - firmware/voice-terminal/main/ota.c
- [[ota.c]] - code - firmware/voice-terminal/main/ota.c
- [[ota_check()]] - code - firmware/voice-terminal/main/ota.c

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/12_OTA_Wireless_Firmware_Updates
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_TestAuth]]
- 1 edge to [[_COMMUNITY_gateway service (prod, sole egress point, 75-mod]]

## Top bridge nodes
- [[ota.c]] - degree 8, connects to 1 community
- [[ota_check()]] - degree 6, connects to 1 community