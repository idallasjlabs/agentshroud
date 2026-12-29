---
source_file: "firmware/voice-terminal/main/ota.c"
type: "code"
community: "12. OTA Wireless Firmware Updates"
location: "L76"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/12_OTA_Wireless_Firmware_Updates
---

# ota_check()

## Connections
- [[_nvs_get_etag()]] - `calls` [EXTRACTED]
- [[_nvs_set_etag()]] - `calls` [EXTRACTED]
- [[_ws_to_https_base()]] - `calls` [EXTRACTED]
- [[app_main()]] - `calls` [INFERRED]
- [[esp_err_t_1]] - `references` [EXTRACTED]
- [[ota.c]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/12_OTA_Wireless_Firmware_Updates