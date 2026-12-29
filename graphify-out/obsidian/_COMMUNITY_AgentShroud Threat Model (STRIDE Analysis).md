---
type: community
members: 12
---

# AgentShroud Threat Model (STRIDE Analysis)

**Members:** 12 nodes

## Members
- [[.constructor()]] - code - docker/config/openclaw/setup-https-proxy.js
- [[.createConnection()]] - code - docker/config/openclaw/setup-https-proxy.js
- [[ConnectProxyAgent]] - code - docker/config/openclaw/setup-https-proxy.js
- [[NO_PROXY_HOSTS]] - code - docker/config/openclaw/setup-https-proxy.js
- [[PatchedWebSocket]] - code - docker/config/openclaw/setup-https-proxy.js
- [[http]] - code - docker/config/openclaw/setup-https-proxy.js
- [[https]] - code - docker/config/openclaw/setup-https-proxy.js
- [[net]] - code - docker/config/openclaw/setup-https-proxy.js
- [[proxyCreateConnection()]] - code - docker/config/openclaw/setup-https-proxy.js
- [[setup-https-proxy.js]] - code - docker/config/openclaw/setup-https-proxy.js
- [[shouldBypass()]] - code - docker/config/openclaw/setup-https-proxy.js
- [[tls]] - code - docker/config/openclaw/setup-https-proxy.js

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_Threat_Model_STRIDE_Analysis
SORT file.name ASC
```
