#!/usr/bin/env python3
"""collect.py — read-only inventory of the AgentShroud repo and its live parts.

Writes docs/project-map/inventory.json: every component and every connection,
each with its source (file:line or the command that showed it) and a confidence
of verified / reported / inferred. Nothing here writes outside docs/project-map/.

Live checks are limited to listing commands: `docker ps --format`, `docker inspect`
filtered to networks, `tailscale serve status --json` (addresses dropped) and
`lsof` listening ports. Secret VALUES are never read: only names from
docker/docker-compose.yml `secrets:`.
"""
import ast, datetime, json, os, re, subprocess, sys

HERE = os.path.dirname(os.path.abspath(__file__)); PM = os.path.dirname(HERE)
REPO = os.path.abspath(os.path.join(PM, '..', '..'))
RAW = os.path.join(PM, 'raw'); os.makedirs(RAW, exist_ok=True)
try:
    import yaml
except ImportError:
    sys.exit('collect.py needs PyYAML. Run it through ./refresh, which finds a Python that has it.')

def sh(cmd, cwd=REPO):
    try:
        return subprocess.run(cmd, cwd=cwd, shell=True, capture_output=True, text=True, timeout=60).stdout
    except Exception:
        return ''
def R(p): return os.path.join(REPO, p)
def read(p):
    try:
        return open(R(p), encoding='utf-8', errors='replace').read()
    except OSError:
        return ''
def loc(path, pat=None):
    """'path:line' of the first line matching pat (regex), or the bare path."""
    if not pat: return path
    for i, line in enumerate(read(path).splitlines(), 1):
        if re.search(pat, line): return '%s:%d' % (path, i)
    return path
def doc1(path):
    """First sentence of a Python module docstring, if any."""
    try:
        d = ast.get_docstring(ast.parse(read(path))) or ''
    except SyntaxError:
        d = ''
    d = ' '.join(d.split())
    m = re.match(r'(.{20,220}?[.!?])(\s|$)', d)
    return (m.group(1) if m else d[:200]).strip()

FILES = [f for f in sh('git ls-files -z').split('\0') if f]
HEAD = sh('git rev-parse --short=10 HEAD').strip(); HEADDATE = sh('git log -1 --format=%cs').strip()
COMPOSE = yaml.safe_load(read('docker/docker-compose.yml'))
VENV = dict(l.split('=', 1) for l in read('docker/versions.env').splitlines() if re.match(r'^[A-Z_]+=', l))
AV = VENV.get('AGENTSHROUD_VERSION', 'version unknown')

# ---------------- live state (listing commands only) ----------------
ps = {}
out = sh("docker ps -a --format '{{.Names}}\t{{.Image}}\t{{.Status}}'")
open(os.path.join(RAW, 'docker-ps.txt'), 'w').write(out)
for l in out.splitlines():
    p = l.split('\t')
    if len(p) == 3: ps[p[0]] = (p[1], p[2])
DOCKER_OK = bool(out.strip())
def live(name):
    if not DOCKER_OK: return 'unreachable', 'docker ps failed'
    if name not in ps: return 'stopped', 'not in docker ps -a'
    img, s = ps[name]
    if s.startswith('Up'): return ('broken' if 'unhealthy' in s else 'running'), '%s (%s)' % (s, img)
    return 'stopped', '%s (%s)' % (s, img)
ts = {}
try:
    ts = json.loads(sh('tailscale serve status --json') or '{}')
except ValueError:
    ts = {}
funnel = sorted(k.split(':')[-1] for k, v in (ts.get('AllowFunnel') or {}).items() if v)
web = {}
for hp, v in (ts.get('Web') or {}).items():
    web[hp.split(':')[-1]] = sorted((v.get('Handlers') or {}).keys())
json.dump({'funnel_ports': funnel, 'web': web, 'tcp_ports': sorted((ts.get('TCP') or {}).keys())}, open(os.path.join(RAW, 'tailscale-serve.json'), 'w'), indent=1)
lsof = sh('lsof -nP -iTCP -sTCP:LISTEN 2>/dev/null')
LISTEN = set(re.findall(r':(\d+) \(LISTEN\)', lsof))
open(os.path.join(RAW, 'listen-ports.txt'), 'w').write('\n'.join(sorted(LISTEN, key=int)))
tsv = sh('tailscale version 2>/dev/null').split('\n')[0].strip()
colima = sh('colima list 2>/dev/null')

# ---------------- the inventory ----------------
comps, edges, claims = {}, [], {}
def C(id, name, ty, d, td='', v='not versioned', h='', st='installed', c='verified', src=(), a=None, files=(), tag=''):
    assert id not in comps, id
    comps[id] = dict(id=id, name=name, type=ty, version=v, host=h, status=st, zone='personal', confidence=c,
                     plain_description=d, technical_description=td, attributes=a or {}, sources=[s for s in src if s], tag=tag)
    for f in files: claims[f] = id
    return id
def E(a, b, ty, label='', c='verified', src=''):
    edges.append({'from': a, 'to': b, 'type': ty, 'label': label, 'confidence': c, 'source': src})
CMP = 'docker/docker-compose.yml'
def svc_src(name): return loc(CMP, r'^  %s:\s*$' % re.escape(name))

# ---- entry points: people and devices
C('owner', 'Owner and collaborators', 'person', 'The owner runs AgentShroud for his own AI agents; invited collaborators can also talk to the bots under tighter rules.',
  'Owner identity is the Telegram user id passed as GATEWAY_OWNER_USER_ID / AGENTSHROUD_OWNER_*; collaborators are tracked by gateway/security/collaborator_tracker.py.',
  st='configured', c='verified', src=[loc('gateway/security/collaborator_tracker.py'), loc(CMP, 'AGENTSHROUD_OWNER_DISPLAY_NAME')], h='Telegram, iPhone, browser')
C('telegram-app', 'Telegram chats', 'app', 'People message the OpenClaw and Hermes bots in Telegram; each bot has its own bot account.',
  'Two distinct bot tokens: telegram_bot_token (OpenClaw) and hermes_telegram_bot_token (Hermes).', h='Telegram apps', st='running', c='verified',
  src=[svc_src('openclaw'), svc_src('hermes')])
C('shortcuts', 'iOS Shortcuts', 'app', 'Apple Shortcuts on iPhone and iPad send shared text, links, photos or voice notes to the gateway.',
  'One HTTPS POST <gateway>/forward with a Bearer token. Contract documented in shortcuts/README.md.', h='iPhone and iPad', st='configured', c='reported',
  src=[loc('shortcuts/README.md', r'/forward. contract')], files=['shortcuts/'])
bx = json.loads(read('browser-extension/manifest.json') or '{}')
C('browser-ext', 'Browser extension', 'extension', 'Sends the current web page or selected text to the gateway from the browser.',
  'Manifest V%s extension; background.js wires a URL forwarder and a selection forwarder to POST /forward (lib/forwarder.js).' % bx.get('manifest_version', '?'),
  v=bx.get('version', 'version unknown'), h='browser-extension/', st='installed', src=[loc('browser-extension/background.js', 'forward')], files=['browser-extension/'])
C('esp32', 'Voice terminal (ESP32)', 'device', 'A small touch-screen speaker box (ESP32-S3-BOX-3) you talk to; it streams audio to the voice gateway.',
  'ESP-IDF firmware in firmware/voice-terminal with an LVGL face submodule (lvgl_kawaii_face). Reaches the voice gateway over the public Funnel path /voice.',
  h='firmware/voice-terminal/', st='installed', src=['firmware/voice-terminal/', '.gitmodules'], files=['firmware/', '.gitmodules'])
C('hosted-agents', 'Hosted AI agents', 'external', 'AI assistants that run in their makers\u2019 clouds (Claude connector, Poke, Gemini Spark, OpenAI Dots) and reach the owner\u2019s tools only through the MCP edge.',
  'They sit outside AgentShroud\u2019s model and egress path, so the Inbound MCP Edge is their single governed boundary.',
  h='', st='running', c='verified', src=[loc('gateway/inbound_edge/__init__.py', 'Hosted agents'), 'docs/inbound-mcp-edge/vendors.md'])
C('conduit', 'Conduit app', 'app', 'An iPhone chat app for Hermes that connects through the public /hermes path.',
  'Talks to the Hermes dashboard via the gateway route /hermes-dashboard, published on Funnel :443 /hermes. Push relay pinned in versions.env (CONDUIT_PUSH_*).',
  v='push relay ' + VENV.get('CONDUIT_PUSH_VERSION', '?'), h='iPhone', st='running', c='reported',
  src=['docker/versions.env', 'INCIDENT-2026-10-16-conduit-and-stability.md'], files=['INCIDENT-2026-10-16-conduit-and-stability.md', 'INCIDENT_2026-10-16_conduit-outage.md'])
C('slack-ws', 'Slack workspace', 'external', 'Bots can also be reached in Slack; inbound Slack events go straight to OpenClaw, outbound posts go through the gateway.',
  'Socket Mode inbound handled by OpenClaw; outbound /slack-api/<method> proxied by the gateway which injects the token.', st='unknown', c='verified',
  src=[loc('gateway/proxy/slack_proxy.py', 'Socket Mode')])
C('rust-cli', 'Command-line client (Rust)', 'app', 'A small terminal program for talking to the gateway API.', 'cli/Cargo.toml: clap + reqwest; one source file.',
  v=(re.search(r'version = "([^"]+)"', read('cli/Cargo.toml')) or [None, 'version unknown'])[1], h='cli/', st='installed', c='verified', src=['cli/Cargo.toml'], files=['cli/'])
C('chatbot', 'Isaiah chat service (old)', 'app', 'An early chat service with a persona; nothing in the current stack starts it.',
  'chatbot/main.py "Phase 3 MVP". Not a service in docker/docker-compose.yml and not referenced by scripts/asb.', h='chatbot/', st='catalog', c='inferred',
  src=[loc('chatbot/main.py', 'Phase 3')], files=['chatbot/'])
C('tui-dashboard', 'Terminal dashboard (planned)', 'doc', 'A planned terminal control centre; the folder holds only a README describing components "to be implemented".',
  'dashboard/README.md lists React components that do not exist. CLAUDE.md describes it as "Terminal control center (TUI + chat console)".', h='dashboard/', st='catalog', c='verified',
  src=[loc('dashboard/README.md', 'to be implemented')], files=['dashboard/'])

# ---- network edge on marvin
fstr = ', '.join(funnel) or 'none'
C('tailscale', 'Tailscale (Serve and Funnel)', 'network', 'The private network that links the owner\u2019s devices to marvin; a few paths are also published to the public internet (Funnel).',
  'tailscale serve publishes gateway and helper ports tailnet-only; Funnel is on for: %s. Script: scripts/tailscale-serve.sh.' % fstr,
  v=tsv or 'version unknown', h='marvin', st='running' if ts else 'unknown', c='verified' if ts else 'reported',
  src=['command: tailscale serve status --json', loc('scripts/tailscale-serve.sh', 'Expose AgentShroud')],
  a={'funnel_ports': fstr, 'tailnet_https_ports': ', '.join(sorted(web, key=lambda x: int(x) if x.isdigit() else 0))})
C('funnel-443', 'Public paths on :443', 'endpoint', 'The public web address of marvin; it forwards /hermes and / to the Hermes dashboard and /voice to the voice gateway.',
  'Handlers on :443: %s.' % ', '.join(web.get('443', [])), h='marvin :443', st='running' if '443' in web else 'unknown',
  c='verified' if web else 'reported', src=['command: tailscale serve status --json'])
st, why = live('agentshroud-edge-funnel'); img = COMPOSE['services']['agentshroud-edge-funnel']['image']
C('edge-funnel', 'Edge Funnel container', 'container', 'A dedicated Tailscale node that publishes only the MCP edge to the internet, so the gateway itself is never public.',
  'tailscale/tailscale container on edge-ingress + edge-egress networks; serve config docker/edge-funnel/serve.json proxies /mcp, /.well-known/, /authorize, /token, /register to agentshroud-mcp-edge:8443. Profile edge-funnel. Live: %s.' % why,
  v=img.split('@')[0].split(':')[-1], h='marvin \u00b7 Docker', st=st, src=[svc_src('agentshroud-edge-funnel'), 'docker/edge-funnel/serve.json', 'command: docker ps'], files=['docker/edge-funnel/'])
st, why = live('agentshroud-mcp-edge')
C('mcp-edge', 'MCP edge container', 'container', 'The internet-facing doorway for hosted AI agents. It only speaks the MCP protocol and checks sign-in; every decision is made by the gateway.',
  'gateway/inbound_edge/edge_app.py (create_app) in its own image; OAuth/JWT via edge_jwt.py + oauth_service.py; forwards calls to the gateway /rpc with edge_gateway_token. Networks dmz + edge-ingress. Live: %s.' % why,
  v=AV, h='marvin \u00b7 Docker', st=st, src=[svc_src('agentshroud-mcp-edge'), loc('gateway/inbound_edge/edge_app.py', 'def create_app'), 'command: docker ps'], files=['docker/mcp-edge/'])
st, why = live('agentshroud-voice-gateway')
C('voice-gw', 'Voice gateway', 'container', 'Turns speech from the voice terminal into text, passes it to an agent, and speaks the reply back.',
  'voice_gateway/server.py (FastAPI) with faster-whisper speech-to-text and Kokoro text-to-speech; listens 127.0.0.1:8765; reaches agents through the gateway. Python 3.12 base image (others use 3.13). Image has no version tag. Live: %s.' % why,
  v='image not tagged', h='marvin \u00b7 Docker', st=st, src=[svc_src('voice-gateway'), loc('voice_gateway/server.py', 'GATEWAY_URL'), 'command: docker ps'], files=['voice_gateway/'])

# ---- the gateway
st, why = live('agentshroud-gateway')
gports = ', '.join(COMPOSE['services']['gateway'].get('ports', []))
C('gateway', 'Gateway container', 'container', 'The security checkpoint. Every message, AI request, web call and tool call from the agents passes through it to be checked, logged and allowed or blocked.',
  'FastAPI app gateway/ingest_api/main.py run by uvicorn; ports %s. Networks internal, isolated, dmz. Falco, ClamAV and Fluent Bit run inside this container. Live: %s.' % (gports, why),
  v=AV, h='marvin \u00b7 Docker', st=st, src=[svc_src('gateway'), 'gateway/Dockerfile', 'command: docker ps'],
  a={'ports': gports, 'python': '3.13-slim (digest pinned)'}, files=['gateway/Dockerfile', 'gateway/verify.sh', 'containers/', 'gateway/__init__.py'])
C('gw-app', 'Gateway web app', 'module', 'The main program inside the gateway: it starts every security module and serves all of the gateway\u2019s web addresses.',
  'gateway/ingest_api/main.py (~4,500 lines, most routes) + lifespan.py (wires modules onto app_state) + middleware, auth, config, state, models, event bus.',
  h='gateway/ingest_api/', src=[loc('gateway/ingest_api/lifespan.py', 'EnhancedApprovalQueue'), 'gateway/ingest_api/main.py'], files=['gateway/ingest_api/'])
C('forward', 'Forward endpoint (/forward)', 'module', 'Where shortcuts, the browser extension and other tools hand content to an agent. It checks the sender, scans the content, sends it to the right agent and records it.',
  'POST /forward and /forward/stream in gateway/ingest_api/routes/forward.py: auth -> router.resolve_target -> pipeline.process_inbound (PII, injection, audit; may queue for approval -> 202) -> router.forward_to_agent -> ledger.record. Undelivered returns 502, not 201. Also /webhook/telegram and /email/send.',
  h='gateway/ingest_api/routes/forward.py', src=[loc('gateway/ingest_api/routes/forward.py', r'@router.post\("/forward"'), loc('gateway/ingest_api/routes/forward.py', '502')], files=['gateway/ingest_api/routes/'])
C('router', 'Agent router', 'module', 'Decides which agent (OpenClaw or Hermes) should receive a message and delivers it.',
  'gateway/ingest_api/router.py resolve_target() and forward_to_agent(): POST {bot.url}{chat_path} (OpenAI-compatible /v1/chat/completions). Bots registry: agentshroud.yaml bots: (example in agentshroud.yaml.example).',
  h='gateway/ingest_api/router.py', src=[loc('gateway/ingest_api/router.py', 'def resolve_target'), loc('gateway/ingest_api/router.py', 'def forward_to_agent'), loc('agentshroud.yaml.example', '^bots:')])
C('pipeline', 'Security pipeline', 'module', 'The chain of checks every inbound and outbound message goes through: hidden instructions, personal data, trust level and the audit record.',
  'gateway/proxy/pipeline.py process_inbound/process_outbound: PromptGuard, PII sanitizer (Presidio), TrustManager, audit hash chain; can queue for approval.',
  h='gateway/proxy/pipeline.py', src=[loc('gateway/ingest_api/routes/forward.py', 'process_inbound'), 'gateway/proxy/pipeline.py'])
C('tg-proxy', 'Telegram proxy', 'module', 'The bots talk to Telegram through this proxy, so every incoming and outgoing chat message is checked.',
  doc1('gateway/proxy/telegram_proxy.py') + ' Route /telegram-api/{path} in main.py; also sends approval buttons to the owner.', h='gateway/proxy/telegram_proxy.py',
  src=[loc('gateway/proxy/telegram_proxy.py', 'Reverse Proxy'), loc('gateway/ingest_api/main.py', r'"/telegram-api/')])
C('slack-proxy', 'Slack proxy', 'module', 'Checks and signs the bots\u2019 outgoing Slack messages.', doc1('gateway/proxy/slack_proxy.py'), h='gateway/proxy/slack_proxy.py',
  src=[loc('gateway/ingest_api/main.py', r'"/slack-api/')])
C('llm-proxy', 'AI model proxy', 'module', 'The agents ask AI models for answers through this proxy. It adds the real keys, logs usage, and switches to a model on marvin when the cloud quota runs out.',
  'gateway/proxy/llm_proxy.py LLMProxy behind /v1/{path}, /api/v1/{path} and /v1beta/{path}; Anthropic/OpenAI/Gemini translators; quota and OOM failover to local backends (Ollama, LM Studio, mlx-lm, Fieldfare, rapid-mlx, oMLX).',
  h='gateway/proxy/llm_proxy.py', src=[loc('gateway/proxy/llm_proxy.py', 'class LLMProxy'), loc('gateway/ingest_api/main.py', r'"/v1/\{path')], files=['gateway/proxy/llm_proxy.py', 'gateway/proxy/anthropic_openai_translator.py', 'gateway/proxy/anthropic_openai_sse_translator.py', 'gateway/proxy/gemini_openai_translator.py', 'gateway/proxy/llm_quota_detector.py'])
C('mcp-proxy', 'Tool-call proxy (MCP)', 'module', 'Checks every tool an agent tries to use through MCP against the allowed list and risk level.',
  'gateway/proxy/mcp_proxy.py + mcp_permissions/mcp_inspector/mcp_audit/mcp_config; routes /mcp/proxy and /mcp/result; policy in agentshroud.yaml mcp_proxy/mcp_policy.',
  h='gateway/proxy/mcp_proxy.py', src=[loc('gateway/ingest_api/main.py', r'"/mcp/proxy"'), loc('agentshroud.yaml.example', '^mcp_policy:')],
  files=['gateway/proxy/mcp_proxy.py', 'gateway/proxy/mcp_permissions.py', 'gateway/proxy/mcp_inspector.py', 'gateway/proxy/mcp_audit.py', 'gateway/proxy/mcp_config.py'])
C('egress', 'Web and egress proxy', 'module', 'All web traffic from the agents leaves through here; unknown websites need the owner\u2019s approval first.',
  'gateway/proxy/http_proxy.py, web_proxy.py, web_content_scanner.py, url_analyzer.py, web_config.py; egress approval queue (/manage/egress/*). Allowed domains in agentshroud.yaml proxy.allowed_domains and per-bot egress_domains.',
  h='gateway/proxy/', src=[loc('gateway/ingest_api/main.py', r'"/manage/egress/\{request_id\}/approve"'), loc('agentshroud.yaml.example', 'allowed_domains')],
  files=['gateway/proxy/http_proxy.py', 'gateway/proxy/web_proxy.py', 'gateway/proxy/web_content_scanner.py', 'gateway/proxy/url_analyzer.py', 'gateway/proxy/web_config.py'])
C('dns-filter', 'DNS filter', 'module', 'Answers the agents\u2019 address lookups and refuses ones on the block list.', 'gateway/proxy/dns_forwarder.py + dns_blocklist.py; /manage/dns routes.',
  h='gateway/proxy/', src=[loc('gateway/ingest_api/main.py', r'"/manage/dns"')], files=['gateway/proxy/dns_forwarder.py', 'gateway/proxy/dns_blocklist.py'])
C('ssh-proxy', 'SSH proxy (/ssh/exec)', 'module', 'The only way the bots may run commands on the owner\u2019s lab computers; every command is checked against an allow list.',
  'gateway/ssh_proxy + POST /ssh/exec, /ssh/write_file in main.py; hosts and denied commands in agentshroud.yaml ssh:. Bots call it via docker/scripts/agentshroud-ssh-exec.sh.',
  h='gateway/ssh_proxy/', src=[loc('gateway/ingest_api/main.py', r'@app.post\("/ssh/exec"\)'), loc('agentshroud.yaml.example', '^ssh:')], files=['gateway/ssh_proxy/'])
C('approvals', 'Approval queue', 'module', 'Holds risky actions (sending email to someone new, deleting files, new websites, installing skills) until the owner says yes or no.',
  'gateway/approval_queue (EnhancedApprovalQueue + aiosqlite ApprovalStore at <data>/agentshroud_approvals.db); /approve routes, /ws/approvals websocket, Telegram inline buttons. queue.py docstring still says "In-memory".',
  h='gateway/approval_queue/', src=[loc('gateway/ingest_api/lifespan.py', 'agentshroud_approvals.db'), loc('gateway/approval_queue/queue.py', 'email_sending'), loc('gateway/ingest_api/routes/approval.py', '/ws/approvals')], files=['gateway/approval_queue/'])
C('edge-svc', 'Edge service (/rpc)', 'module', 'The gateway side of the MCP edge: it decides whether each hosted-agent tool call is allowed, asks for approval on writes, and runs the tool.',
  'gateway/inbound_edge routes.py POST /rpc -> call_pipeline.py -> facades.py tools: vault_* (Obsidian Local REST API), lab_search (SearXNG), pke_status (podcast feeds), delegate_to_hermes. Two STUB profiles refuse by design (static bearer, Slack/Teams bridge).',
  h='gateway/inbound_edge/', src=[loc('gateway/inbound_edge/routes.py', r'"/rpc"'), loc('gateway/inbound_edge/profiles.py', 'STUB')],
  files=[f for f in FILES if f.startswith('gateway/inbound_edge/') and not f.endswith(('edge_app.py', 'edge_jwt.py', 'oauth_service.py'))] + ['config/'])
C('edge-auth', 'Edge sign-in (OAuth)', 'module', 'Lets hosted agents sign in with OAuth and gives them short-lived signed tokens.',
  'gateway/inbound_edge/edge_jwt.py + oauth_service.py + edge_app.py; signing key secret edge_signing_key.', h='gateway/inbound_edge/',
  src=['gateway/inbound_edge/edge_jwt.py', 'gateway/inbound_edge/oauth_service.py'], files=['gateway/inbound_edge/edge_app.py', 'gateway/inbound_edge/edge_jwt.py', 'gateway/inbound_edge/oauth_service.py'])
C('soc', 'Control center (/manage, /soc)', 'module', 'The owner\u2019s web dashboards: security reports, scanners, quarantine, approvals, egress rules and the kill switch.',
  'gateway/web (management.py, dashboard_endpoints, api) + gateway/soc (/soc/v1 Shared Command Layer with RBAC) + gateway/dashboard.', h='gateway/web/, gateway/soc/',
  src=[loc('gateway/soc/router.py', 'SOC Shared'), loc('gateway/web/management.py', 'Management Dashboard')], files=['gateway/web/', 'gateway/soc/', 'gateway/dashboard/'])
C('hermes-dash', 'Hermes dashboard route', 'module', 'Passes the Hermes web dashboard through the gateway so phones can reach it.',
  'HTTP and websocket /hermes-dashboard/{path} in main.py -> hermes:9119; published on Funnel :443 / and /hermes.', h='gateway/ingest_api/main.py',
  src=[loc('gateway/ingest_api/main.py', r'"/hermes-dashboard/\{path')])
C('canvas', 'Canvas proxy', 'module', 'Serves OpenClaw\u2019s canvas pages through the gateway with Tailscale identity headers removed.', 'gateway/proxy/canvas_proxy.py.',
  h='gateway/proxy/canvas_proxy.py', src=['gateway/proxy/canvas_proxy.py'], files=['gateway/proxy/canvas_proxy.py'])

# in-container scanners and tools (versions from gateway/Dockerfile ARGs)
def arg(name, f='gateway/Dockerfile'):
    m = re.search(r'ARG %s=([^\s#]+)' % name, read(f)); return m.group(1) if m else 'version unknown'
for cid, nm, var, d in [('falco', 'Falco', 'FALCO_VERSION', 'Watches what programs do inside the containers and raises alerts on suspicious behaviour.'),
                        ('fluentbit', 'Fluent Bit', 'FLUENT_BIT_VERSION', 'Collects and forwards the security logs.'),
                        ('trivy', 'Trivy', 'TRIVY_VERSION', 'Scans container images for known vulnerabilities.'),
                        ('cosign', 'Cosign', 'COSIGN_VERSION', 'Checks image signatures.'),
                        ('syft', 'Syft', 'SYFT_VERSION', 'Lists every package inside an image (software bill of materials).'),
                        ('slsa', 'SLSA verifier', 'SLSA_VERSION', 'Checks build provenance of downloaded tools.'),
                        ('falcoctl', 'falcoctl', 'FALCOCTL_VERSION', 'Fetches Falco rules.'),
                        ('docker-cli', 'Docker CLI (in images)', 'DOCKER_CLI_VERSION', 'Lets the gateway and OpenClaw talk to Docker through the socket proxy.'),
                        ('op-cli', '1Password CLI', 'OP_CLI_MIN_VERSION', 'Fetches the bots\u2019 credentials from 1Password at run time.')]:
    C(cid, nm, 'tool', d, 'Installed in the gateway image (gateway/Dockerfile ARG %s); used at run time by the gateway\u2019s scan and verify routes, not during the image build.' % var, v=arg(var), h='inside gateway container', st='installed',
      src=[loc('gateway/Dockerfile', 'ARG %s=' % var)], tag='scanner' if cid in ('trivy', 'cosign', 'syft', 'slsa', 'falcoctl', 'docker-cli', 'op-cli') else '')
C('clamav', 'ClamAV', 'tool', 'Scans files for malware.', 'Installed in gateway/Dockerfile (Debian package, version follows the base image); signatures in volume clamav-db; /manage/scan/clamav.',
  v='version unknown (Debian package)', h='inside gateway container', src=[loc('gateway/Dockerfile', 'clamav')])
C('openscap', 'OpenSCAP', 'tool', 'Checks the container setup against hardening benchmarks.', 'docker/scap-content + /manage/scan/openscap.', v='version unknown', h='inside gateway container',
  src=[loc('gateway/ingest_api/main.py', r'"/manage/scan/openscap"')], files=['docker/scap-content/'], tag='scanner')

# security modules: one part per file
for f in sorted(x for x in FILES if re.match(r'gateway/security/[^/]+\.py$', x) and not x.endswith('__init__.py')):
    base = os.path.basename(f)[:-3]
    C('sec-' + base, base.replace('_', ' ').capitalize(), 'module', doc1(f) or 'Security module (no description in the file).', 'File %s.' % f,
      h='gateway/security/', src=[f], files=[f], tag='security')
claims['gateway/security/'] = 'gateway'
# remaining proxy modules
for f in sorted(x for x in FILES if re.match(r'gateway/proxy/[^/]+\.py$', x) and not x.endswith('__init__.py')):
    if f in claims or f in ('gateway/proxy/pipeline.py', 'gateway/proxy/telegram_proxy.py', 'gateway/proxy/slack_proxy.py'): continue
    base = os.path.basename(f)[:-3]
    C('px-' + base, base.replace('_', ' ').capitalize(), 'module', doc1(f) or 'Proxy helper module.', 'File %s.' % f, h='gateway/proxy/', src=[f], files=[f], tag='proxy')
claims.update({'gateway/proxy/pipeline.py': 'pipeline', 'gateway/proxy/telegram_proxy.py': 'tg-proxy', 'gateway/proxy/slack_proxy.py': 'slack-proxy', 'gateway/proxy/__init__.py': 'pipeline'})
for sub, nm, d in [('runtime', 'Container runtimes', 'Starts agents on Docker, Podman or Apple containers.'), ('cli', 'Gateway CLI (Python)', 'A Python command-line client for the gateway.'),
                   ('tools', 'Gateway tools', 'Helper tools shipped with the gateway.'), ('utils', 'Gateway utilities', 'Shared helper code.'), ('skills', 'Gateway skills', 'Skill files the gateway serves.')]:
    C('gw-' + sub, nm, 'module', d, 'gateway/%s/' % sub, h='gateway/%s/' % sub, src=['gateway/%s/' % sub], files=['gateway/%s/' % sub], tag='gwcode')
C('gw-tests', 'Gateway tests', 'test', 'The automated checks for the gateway, run on every change.', 'pytest suite in gateway/tests (%d files); pytest.ini at repo root.' % sum(f.startswith('gateway/tests/') for f in FILES),
  h='gateway/tests/', src=['gateway/tests/', 'pytest.ini'], files=['gateway/tests/', 'pytest.ini', '.benchmarks/'])
C('gw-openapi', 'Gateway API description', 'config', 'A machine-readable list of the gateway\u2019s web addresses.', 'gateway/openapi.json, exported by scripts/export-openapi.sh.',
  h='gateway/openapi.json', st='configured', src=['gateway/openapi.json'], files=['gateway/openapi.json', 'gateway/README.md'])
# gateway Python dependencies
for line in read('gateway/requirements.txt').splitlines():
    m = re.match(r'^([A-Za-z0-9_.\-\[\]]+)\s*([<>=!~].*)?$', line.strip())
    if not m: continue
    name = re.sub(r'\[.*\]', '', m.group(1))
    C('lib-' + name.lower(), name, 'library', 'A Python package the gateway needs.', 'gateway/requirements.txt (exact pins in gateway/requirements.lock).', v=(m.group(2) or 'unpinned').strip(),
      h='gateway image', src=[loc('gateway/requirements.txt', '^' + re.escape(m.group(1)))], tag='lib')
claims.update({'gateway/requirements.txt': 'gateway', 'gateway/requirements.lock': 'gateway', 'gateway/pyproject.toml': 'gateway'})
# HTTP routes
routes = []
for f in FILES:
    if not f.startswith('gateway/') or '/tests/' in f or not f.endswith('.py'): continue
    for i, l in enumerate(read(f).splitlines(), 1):
        m = re.search(r'@(?:app|router|[a-z_]+_router)\.(get|post|put|delete|patch|websocket|api_route)\(\s*"([^"]+)"', l)
        if m: routes.append((m.group(2), m.group(1), f, i))
seen = set()
for path, meth, f, i in sorted(routes):
    rid = 'rt-' + re.sub(r'[^a-z0-9]+', '-', (meth + path).lower()).strip('-')
    if rid in seen: rid += '-%d' % i
    seen.add(rid)
    C(rid, '%s %s' % ('WS' if meth == 'websocket' else 'ANY' if meth == 'api_route' else meth.upper(), path), 'route', 'A web address the gateway or MCP edge answers.', '%s:%d' % (f, i),
      h=f, src=['%s:%d' % (f, i)], tag='route', a={'file': f})

# ---- agents and their helpers
st, why = live('agentshroud-openclaw')
C('openclaw', 'OpenClaw', 'agent', 'The main AI agent. It chats on Telegram and Slack, runs skills and scheduled jobs, and can only reach the outside world through the gateway.',
  'Node 24 image docker/bots/openclaw/Dockerfile with OpenClaw %s patched by apply-patches.js; OpenAI-compatible /v1/chat/completions on :18789; only on the isolated network. Startup script docker/scripts/start-agentshroud.sh. Live: %s.' % (VENV.get('OPENCLAW_VERSION'), why),
  v='OpenClaw %s (image %s)' % (VENV.get('OPENCLAW_VERSION'), AV), h='marvin \u00b7 Docker', st=st, src=[svc_src('openclaw'), 'docker/versions.env', loc('agentshroud.yaml.example', '^  openclaw:'), 'command: docker ps'],
  files=['docker/bots/openclaw/'])
st, why = live('agentshroud-hermes-v2')
C('hermes', 'Hermes Agent', 'agent', 'The second AI agent, kept fully separate from OpenClaw. It runs scheduled research and report jobs, the Daily Brief, and backs the Conduit app.',
  'Built FROM the Nous Research hermes-agent image pinned by digest (HERMES_IMAGE) plus AgentShroud layers; API :8642, dashboard :9119; compose profile hermes/full; container agentshroud-hermes-v2. Live: %s.' % why,
  v='Hermes %s (image %s)' % (VENV.get('HERMES_VERSION'), AV), h='marvin \u00b7 Docker', st=st, src=[svc_src('hermes'), 'docker/versions.env', 'command: docker ps'], files=['docker/bots/hermes/', 'docker/bots/'])
st, why = live('agentshroud-docker-socket-proxy')
C('sock-proxy', 'Docker socket proxy', 'container', 'Lets the agents start helper containers without giving them full control of Docker.',
  'tecnativa/docker-socket-proxy pinned by digest; isolated network only. Live: %s.' % why, v='digest pinned', h='marvin \u00b7 Docker', st=st, src=[svc_src('docker-socket-proxy'), 'command: docker ps'], files=['docker/docker-socket-proxy/'])
gh = [n for n in ps if n.startswith('openclaw-mcp-github')]
C('gh-mcp', 'GitHub MCP server containers', 'container', 'Helper containers that give OpenClaw GitHub tools. They are started outside the compose file and use a floating "latest" image.',
  'Seen live: %s, image ghcr.io/github/github-mcp-server:latest. Not declared in docker/docker-compose.yml.' % (', '.join(gh) or 'none'), v='latest (floating tag)', h='marvin \u00b7 Docker',
  st='running' if any(ps[n][1].startswith('Up') for n in gh) else 'stopped', c='verified', src=['command: docker ps'])
C('oc-config', 'OpenClaw config', 'config', 'OpenClaw\u2019s settings, agent rules, workspace files and the patches applied at start.',
  'docker/config/openclaw: apply-patches.js, AGENTS.md, manifest.json, agents/, workspace/, mcp/.', h='docker/config/openclaw/', st='configured', src=['docker/config/openclaw/apply-patches.js'],
  files=['docker/config/openclaw/'])
C('hm-config', 'Hermes config', 'config', 'Hermes\u2019s identity (SOUL.md), settings, agents and workspace files.', 'docker/config/hermes: SOUL.md, agents/, workspace/.', h='docker/config/hermes/', st='configured',
  src=['docker/config/hermes/SOUL.md'], files=['docker/config/hermes/', 'docker/config/ssh/', 'docker/config/'])
C('bot-scripts', 'Container scripts', 'script', 'Start-up, health, security and helper scripts baked into the containers.', 'docker/scripts (%d files), e.g. start-agentshroud.sh, agentshroud-ssh-exec.sh, killswitch.sh.' % sum(f.startswith('docker/scripts/') for f in FILES),
  h='docker/scripts/', src=['docker/scripts/'], files=['docker/scripts/', 'docker/CMDs/', 'docker/seccomp/', 'docker/falco/', 'docker/fluent-bit/', 'docker/wazuh/', 'docker/Dockerfile.agentshroud', 'docker/upgrade.sh', 'docker/setup-secrets.sh', 'docker/README.md', 'docker/QUICKSTART.md', 'docker/DOCKER-VPN-NETWORKING.md', 'docker/SYSTEM-INSTRUCTIONS-SECURITY.md', 'docker/bot-capabilities.md', 'docker/tests/', 'docker/.gitignore'])
for bot, path in (('openclaw', 'docker/config/openclaw/cron/'), ('hermes', 'docker/config/hermes/cron/')):
    for f in FILES:
        if f.startswith(path + 'prompts/'):
            n = os.path.basename(f).rsplit('.', 1)[0]
            C('job-%s-%s' % (bot, n), n.replace('-', ' ').capitalize(), 'job', 'A scheduled job that %s runs on its own.' % ('OpenClaw' if bot == 'openclaw' else 'Hermes'),
              'Prompt %s; schedule in %sjobs.%s.' % (f, path, 'json' if bot == 'openclaw' else 'yaml'), h=bot, st='configured', c='verified', src=[f], files=[f], tag='job-' + bot)
            E('job-%s-%s' % (bot, n), bot, 'runs-on', 'runs as a scheduled job', src=f)
    for f in FILES:
        if f.startswith(path) and f not in claims: claims[f] = bot
skill_dirs = sorted({f.split('/')[2] for f in FILES if f.startswith('skills/openclaw/')})
for s in skill_dirs:
    C('sk-' + s, s, 'skill', 'An OpenClaw skill: written instructions that teach the agent one job.', 'skills/openclaw/%s/' % s, h='skills/openclaw/', st='installed', src=['skills/openclaw/%s/' % s], files=['skills/openclaw/%s/' % s], tag='skill')
for s in sorted({f.split('/')[2] for f in FILES if f.startswith('skills/custom/')}):
    C('skc-' + s, s, 'skill', 'An AgentShroud-written skill for the agents.', 'skills/custom/%s/' % s, h='skills/custom/', st='installed', src=['skills/custom/%s/' % s], files=['skills/custom/%s/' % s], tag='skill')
claims['skills/README.md'] = 'sk-' + skill_dirs[0] if skill_dirs else None
C('bot-skills', 'Bot skill libraries (in images)', 'config', 'The larger skill sets synced into each bot\u2019s config (115 files each).', 'docker/config/openclaw/skills and docker/config/hermes/skills.', h='docker/config/', st='configured', src=['docker/config/openclaw/skills/'])

# ---- data stores
C('ledger', 'Forward ledger', 'store', 'A record of every piece of content forwarded to an agent, with a fingerprint so it cannot be changed unnoticed.',
  'gateway/ingest_api/ledger.py DataLedger: aiosqlite, WAL; path from config.ledger; GET/DELETE /ledger.', h='gateway-data volume', st='running', c='verified',
  src=[loc('gateway/ingest_api/ledger.py', 'aiosqlite.connect'), loc('gateway/ingest_api/lifespan.py', 'DataLedger')])
C('approvals-db', 'Approvals database', 'store', 'Keeps waiting approvals so they survive a restart.', 'SQLite <AGENTSHROUD_DATA_DIR>/agentshroud_approvals.db via ApprovalStore.', h='gateway-data volume', st='running',
  src=[loc('gateway/ingest_api/lifespan.py', 'agentshroud_approvals.db')])
C('audit-db', 'Audit log database', 'store', 'The tamper-evident log of security decisions (each entry is chained to the previous one).', 'SQLite /app/data/audit.db via gateway/security/audit_store.py; SHA-256 hash chain (ADR-005).',
  h='gateway-data volume', st='running', src=[loc('gateway/ingest_api/lifespan.py', 'audit.db')])
C('drift-db', 'Drift database', 'store', 'Remembers the expected container settings so changes can be spotted.', 'SQLite <data>/drift.db via DriftDetector.', h='gateway-data volume', st='running',
  src=[loc('gateway/ingest_api/lifespan.py', 'drift.db')])
C('replay-db', 'Telegram replay buffer', 'store', 'A short-term store of recent Telegram updates so messages are not lost or replayed twice.', 'gateway/proxy/telegram_replay.py (SQLite), closed in lifespan shutdown.',
  h='gateway-data volume', st='running', c='inferred', src=[loc('gateway/ingest_api/lifespan.py', 'replay buffer')])
C('edge-store', 'Edge state store', 'store', 'Keeps the MCP edge\u2019s registered clients, tokens, approval tickets and write budgets.', 'gateway/inbound_edge/store.py.', h='gateway-data volume', st='running', c='inferred',
  src=['gateway/inbound_edge/store.py'])
C('obsidian', 'Obsidian vault', 'external', 'The owner\u2019s notes. Hosted agents read and add notes through the edge\u2019s vault tools.',
  'Obsidian Local REST API on the host (AGENTSHROUD_EDGE_OBSIDIAN_URL), key = secret obsidian_api_key.', h='marvin (host app)', st='unknown', c='verified', src=[loc('gateway/inbound_edge/service.py', 'AGENTSHROUD_EDGE_OBSIDIAN_URL')])
C('reports', 'Upgrade reports and handoff', 'store', 'The written results of each Sunday upgrade, plus the machine-readable file that lets prod upgrade only after dev passed.',
  'reports/upgrade-*.md (%d tracked) and the dev->prod handoff JSON written by sunday-upgrade-apply.sh --env dev.' % sum(f.startswith('reports/') for f in FILES), h='reports/',
  st='running', src=[loc('scripts/sunday-upgrade-apply.sh', 'handoff')], files=['reports/'])
for vname in (COMPOSE.get('volumes') or {}):
    C('vol-' + vname, vname, 'store', 'A Docker storage volume that keeps data between restarts.', 'Named volume in docker/docker-compose.yml.', h='Colima VM disk', st='configured',
      src=[loc(CMP, r'^  %s:' % re.escape(vname))], tag='volume')

# ---- outside services
EXT = [('anthropic', 'Anthropic (Claude)', 'anthropic', 'The main cloud AI model the agents use.', 'https://api.anthropic.com; secret anthropic_oauth_token; default cloud model ref ' + (re.search(r'AGENTSHROUD_CLOUD_MODEL_REF:-([^}]+)', read(CMP)) or [0, '?'])[1], loc('gateway/proxy/llm_proxy.py', 'ANTHROPIC_API_BASE =')),
       ('openai', 'OpenAI', 'openai', 'A second cloud AI provider.', 'https://api.openai.com; secret openai_api_key.', loc('gateway/proxy/llm_proxy.py', 'OPENAI_API_BASE =')),
       ('gemini', 'Google Gemini', 'googlegemini', 'Google\u2019s cloud AI models.', 'https://generativelanguage.googleapis.com via /v1beta; secret google_api_key.', loc('gateway/proxy/llm_proxy.py', 'GOOGLE_API_BASE =')),
       ('tg-api', 'Telegram Bot API', 'telegram', 'Telegram\u2019s servers, which deliver the bots\u2019 chat messages.', 'api.telegram.org, reached only through the gateway Telegram proxy.', loc('gateway/proxy/telegram_proxy.py', 'api.telegram.org')),
       ('slack-api', 'Slack API', 'slack', 'Slack\u2019s servers.', 'slack.com Web API + Socket Mode; secrets slack_bot_token, slack_app_token, slack_signing_secret (+ Hermes pair).', loc('gateway/proxy/slack_proxy.py', 'Slack API')),
       ('brave', 'Brave Search', 'brave', 'Web search used by Hermes.', 'api.brave.com; secret brave_api_key.', loc('agentshroud.yaml.example', 'api.brave.com')),
       ('github', 'GitHub', 'github', 'Hosts the code, runs the automated checks, and gives agents repository tools.', 'Repo origin, GitHub Actions, GitHub Pages; secret github_pat (Hermes).', '.github/workflows/'),
       ('onepassword', '1Password', 'onepassword', 'Holds the bots\u2019 own credentials; the bots fetch them at run time.', '1password_bot_* secrets + a service-account token file; op CLI in the images.', loc(CMP, '1password_bot_email')),
       ('healthchecks', 'Healthchecks.io', 'clock', 'Gets a regular "still alive" ping from each container and alerts if it stops.', 'Secrets gateway_/openclaw_/hermes_healthchecks_url.', loc(CMP, 'gateway_healthchecks_url')),
       ('nous', 'Nous Research portal', 'cloud', 'Where the Hermes agent software and its services come from.', 'portal.nousresearch.com in Hermes egress_domains; base image nousresearch/hermes-agent.', loc('agentshroud.yaml.example', 'nousresearch')),
       ('searxng', 'SearXNG (local search)', 'searxng', 'A private search engine on marvin used by the edge\u2019s lab_search tool.', 'Container searxng-local (another project), default http://searxng-local:8080.', loc('gateway/inbound_edge/service.py', 'SEARXNG_URL')),
       ('pke-feeds', 'Podcast feeds', 'globe', 'The owner\u2019s podcast feeds that pke_status checks.', 'AGENTSHROUD_EDGE_PKE_FEEDS (comma-separated https URLs).', loc('gateway/inbound_edge/service.py', 'PKE_FEEDS')),
       ('registries', 'Image and package registries', 'docker', 'Where base images and packages are downloaded from during builds.', 'Docker Hub, ghcr.io, PyPI, npm, GitHub Releases (Trivy, Syft, Cosign...).', 'gateway/Dockerfile')]
for cid, nm, ic, d, td, s in EXT:
    st = 'running' if cid == 'searxng' and live('searxng-local')[0] == 'running' else 'unknown'
    C(cid, nm, 'external', d, td, h='marvin \u00b7 Docker (other project)' if cid == 'searxng' else '', st=st, c='verified', src=[s, 'command: docker ps' if cid == 'searxng' else ''], a={'icon': ic})
# local model servers on marvin (status from listening ports)
for cid, nm, port, var in [('ollama', 'Ollama', '11434', 'OLLAMA_API_BASE'), ('lmstudio', 'LM Studio', '1234', 'LMSTUDIO_API_BASE'), ('mlxlm', 'mlx-lm server', '8234', 'MLXLM_API_BASE'),
                           ('fieldfare', 'Turbo Fieldfare', '8238', 'FIELDFLARE_API_BASE'), ('rapidmlx', 'rapid-mlx', '8002', 'RAPID_MLX_API_BASE'), ('omlx', 'oMLX', '8000', 'OMLX_API_BASE')]:
    C(cid, nm, 'model', 'An AI model server running on marvin itself, used when the cloud is unavailable or for local-only jobs.',
      'host.docker.internal:%s (%s in gateway/proxy/llm_proxy.py). Status from listening ports (lsof).' % (port, var), v='version unknown', h='marvin :%s' % port,
      st='running' if port in LISTEN else 'stopped', src=[loc('gateway/proxy/llm_proxy.py', '%s =' % var), 'command: lsof -iTCP -sTCP:LISTEN'])

# ---- where it runs
C('marvin', 'marvin (Mac Studio)', 'machine', 'The owner\u2019s home Mac that runs the whole production stack.', 'macOS host; production checkout at ~/Development/agentshroud (bind-mounted into the gateway).',
  h='marvin', st='running', src=['CLAUDE.md'], c='verified')
cm = re.search(r'default\s+(\w+)\s+(\w+)\s+(\d+)\s+(\S+)\s+(\S+)', colima)
C('colima', 'Colima VM', 'vm', 'The Linux virtual machine on marvin where Docker and all the containers run.', 'colima list: %s.' % (' '.join(cm.groups()) if cm else 'not readable'),
  v='%s CPU / %s / %s disk' % (cm.group(3), cm.group(4), cm.group(5)) if cm else 'version unknown', h='marvin', st='running' if cm and cm.group(1) == 'Running' else 'unknown', src=['command: colima list'])
for net, cfg in (COMPOSE.get('networks') or {}).items():
    sub = ((cfg.get('ipam') or {}).get('config') or [{}])[0].get('subnet', '')
    C('net-' + net, net, 'network', 'A private Docker network between containers%s.' % (' with no route to the internet' if cfg.get('internal') else ''),
      'bridge %s, internal=%s.' % (sub, bool(cfg.get('internal'))), h='Colima VM', st='configured', src=[loc(CMP, r'^  %s:' % re.escape(net))], tag='dnet')
C('prod-stack', 'Production stack', 'service', 'The live AgentShroud containers on marvin, run from the owner\u2019s account.',
  'Compose project "agentshroud" from docker/docker-compose.yml, managed by scripts/asb. Gateway 8080, bot 18789, edge 8443.', v=AV, h='marvin', st='running' if DOCKER_OK else 'unknown',
  src=[loc('scripts/asb', 'PROJECT="agentshroud"'), 'command: docker ps'])
C('dev-stack', 'Dev stack (agentshroud-bot)', 'service', 'A second copy of the stack on the same Mac under a separate account, where upgrades are tried first.',
  'Compose project "agentshroud-bot" with docker/docker-compose.agentshroud-bot.marvin.yml (gateway 9080, bot 18790, edge 9443). Not visible from the owner account\u2019s Docker.',
  v='version unknown', h='marvin (agentshroud-bot account)', st='unreachable', c='reported', src=[loc('scripts/asb', 'PROJECT="agentshroud-bot"'), 'docker/docker-compose.agentshroud-bot.marvin.yml'],
  files=['docker/docker-compose.agentshroud-bot.marvin.yml'])
C('lab-hosts', 'Lab host overrides', 'config', 'Settings for running the stack on the owner\u2019s other lab machines (trillian, raspberrypi).', 'docker/docker-compose.agentshroud-bot.trillian.yml and .raspberrypi.yml.',
  h='trillian, raspberrypi', st='configured', c='verified', src=['docker/docker-compose.agentshroud-bot.trillian.yml'],
  files=['docker/docker-compose.agentshroud-bot.trillian.yml', 'docker/docker-compose.agentshroud-bot.raspberrypi.yml'])
C('compose', 'Main compose file', 'config', 'The file that declares every container, network, volume and secret of the stack.', 'docker/docker-compose.yml (%d services).' % len(COMPOSE['services']),
  h='docker/docker-compose.yml', st='configured', src=[CMP], files=[CMP, 'docker/.env.example', 'docker/config/inbound-edge/'])
C('alt-compose', 'Other compose files', 'config', 'Older "secure" and "sidecar" stack layouts and examples. The production stack does not use them.',
  'docker-compose.secure.yml (two-network proxy mode), docker-compose.sidecar.yml (optional scanning), examples/*. CLAUDE.md still tells you to start the gateway with docker-compose.secure.yml.',
  h='repo root, examples/', st='catalog', c='verified', src=['docker-compose.secure.yml', 'docker-compose.sidecar.yml', loc('CLAUDE.md', 'docker-compose.secure.yml')],
  files=['docker-compose.secure.yml', 'docker-compose.sidecar.yml', 'examples/'])
C('yaml-config', 'agentshroud.yaml', 'config', 'The main settings file: which bots exist, allowed websites, approval rules, SSH hosts and module switches.',
  'Live agentshroud.yaml is gitignored; agentshroud.yaml.example is the tracked template.', h='repo root', st='configured', c='verified', src=[loc('agentshroud.yaml.example', '^bots:')], files=['agentshroud.yaml.example'])
C('versions-env', 'Version pins', 'config', 'One file that pins the versions of AgentShroud, OpenClaw, Hermes and the Conduit relay.', ', '.join('%s=%s' % kv for kv in VENV.items() if 'IMAGE' not in kv[0]),
  v=AV, h='docker/versions.env', st='configured', src=['docker/versions.env'], files=['docker/versions.env'])
C('launchd', 'Scheduled start-ups (launchd)', 'job', 'macOS jobs that start Colima at boot and start the Sunday upgrade every Sunday morning.',
  'scripts/launchd/com.agentshroud.sunday-upgrade.plist (Hour 6, Minute 0) and com.agentshroud.colima-autostart.plist.', h='marvin', st='configured', c='verified',
  src=[loc('scripts/launchd/com.agentshroud.sunday-upgrade.plist', 'Hour')], files=['scripts/launchd/'])
# secrets by NAME only
svc_secrets = {s: [x if isinstance(x, str) else x.get('source') for x in v.get('secrets', [])] for s, v in COMPOSE['services'].items()}
for name, cfg in (COMPOSE.get('secrets') or {}).items():
    users = [s for s, l in svc_secrets.items() if name in l]
    C('sec:' + name, name, 'secret', 'A secret kept in a file and handed to containers that need it (name only; the value is never recorded).',
      'Declared in docker/docker-compose.yml secrets:, file %s; mounted into: %s.' % (os.path.basename((cfg or {}).get('file', '')), ', '.join(users) or 'nothing'),
      h='docker/secrets/ (gitignored)', st='configured' if users else 'catalog', src=[loc(CMP, r'^  %s:' % re.escape(name))], tag='secret')
C('sec:1password_service_account', '1password_service_account', 'secret', 'A 1Password service-account token file the bots expect at start (name only).',
  'Referenced as OP_SERVICE_ACCOUNT_TOKEN_FILE=/run/secrets/1password_service_account but NOT declared under compose secrets:; tracked placeholder docker/1password_service_account is empty.',
  h='docker/secrets/', st='unknown', c='inferred', src=[loc(CMP, '1password_service_account')], tag='secret', files=['docker/1password_service_account', 'docker/secrets/'])

# ---- build, test, release
for f in sorted(x for x in FILES if x.startswith('.github/workflows/')):
    w = yaml.safe_load(read(f)) or {}
    on = w.get(True, w.get('on'))
    trig = ', '.join(on) if isinstance(on, (dict, list)) else str(on)
    jobs = ', '.join(w.get('jobs', {}))
    cid = 'wf-' + os.path.basename(f).rsplit('.', 1)[0]
    C(cid, w.get('name', f), 'workflow', {'wf-ci': 'Runs the tests, lint, secret scan and docs checks on every push and pull request.',
                                         'wf-macos': 'Runs the tests on macOS and the performance benchmark after each merge to main, daily, or on demand.',
                                         'wf-security-scan': 'Signs images and scans them and the code for vulnerabilities on every push and pull request.',
                                         'wf-release': 'Builds a release when a version tag is pushed. Pushing images to a registry is switched off.',
                                         'wf-pages': 'Publishes the project website.', 'wf-update-cve-page': 'Every day, syncs the CVE list and updates the public CVE page.',
                                         'wf-block-destructive-branch': 'Refuses pull requests from branches that would wipe out work.'}.get(cid, 'A GitHub Actions workflow.'),
      'Triggers: %s. Jobs: %s.' % (trig, jobs), h='GitHub Actions', st='configured', c='verified', src=[f], files=[f])
claims.update({f: 'wf-ci' for f in FILES if f.startswith('.github/') and not f.startswith(('.github/workflows/', '.github/agents/'))})
C('sunday-launcher', 'Sunday upgrade launcher', 'script', 'Every Sunday, starts an unattended Claude Code session that decides what to upgrade, then calls the deterministic upgrade script.',
  'scripts/sunday-upgrade.sh: tmux + Claude Code remote-control session driven by prompts/sunday-upgrade.md; exit codes 0-10/126/127; --force --reason for on-demand runs.',
  h='scripts/sunday-upgrade.sh', st='configured', src=[loc('scripts/sunday-upgrade.sh', 'REMOTE CONTROL')], files=['scripts/sunday-upgrade.sh', 'scripts/hermes-cron/'])
C('sunday-prompt', 'Sunday upgrade instructions', 'prompt', 'The owner-written instructions the Sunday session follows.', 'prompts/sunday-upgrade.md.', h='prompts/', st='configured', src=['prompts/sunday-upgrade.md'], files=['prompts/'])
C('sunday-apply', 'Sunday upgrade gates', 'script', 'The rule-bound part of the upgrade: checks, scans, rebuilds, health checks, rollback, and the dev-to-prod handoff. Its exit code is the verdict.',
  'scripts/sunday-upgrade-apply.sh --env dev|prod, phases preflight|discover|baseline|scan|apply|verify; exit 15 = no dev PASS today, 21 = scan proved nothing, 25 = nothing upgraded, 26 = live images not from handoff pins.',
  h='scripts/sunday-upgrade-apply.sh', st='configured', src=[loc('scripts/sunday-upgrade-apply.sh', 'DETERMINISTIC'), loc('scripts/sunday-upgrade-apply.sh', 'NOTHING WAS UPGRADED')],
  files=['scripts/sunday-upgrade-apply.sh', 'scripts/sunday-upgrade-approve.sh', 'scripts/sunday-rollback.sh', 'scripts/lib/sunday-scan.sh'])
C('discover', 'Upstream version finder', 'script', 'Looks up the newest releases of OpenClaw, Hermes and other wrapped agents.', 'scripts/discover_upstream_versions.py.', h='scripts/', st='configured',
  src=['scripts/discover_upstream_versions.py'], files=['scripts/discover_upstream_versions.py'])
C('cve-triage', 'CVE triage', 'script', 'Checks each published vulnerability against what the gateway can block, and flags gaps.', 'scripts/triage-cve-mitigations.py (Coverage: NONE = gap), sync-cve-registry.py, generate-cve-page.py.',
  h='scripts/', st='configured', src=['scripts/triage-cve-mitigations.py'], files=['scripts/triage-cve-mitigations.py', 'scripts/sync-cve-registry.py', 'scripts/generate-cve-page.py', 'scripts/auto_remediate_cves.py'])
C('asb', 'asb (stack manager)', 'script', 'The owner\u2019s command for building, starting, rebuilding and checking the stack, for both prod and dev.',
  'scripts/asb: chooses compose project agentshroud / agentshroud-bot, builds images, runs compose, extracts secrets from 1Password. `asb rebuild` takes Hermes down unless passed full/hermes.',
  h='scripts/asb', st='configured', src=[loc('scripts/asb', 'PROJECT=')], files=['scripts/asb', 'scripts/lib/'])
C('deploy-scripts', 'Deploy and rollback scripts', 'script', 'Deploy, post-deploy checks, emergency rollback and canary deploys.', 'scripts/deploy*.sh, post-deploy-check.sh, emergency-rollback.sh, canary-*.sh, update-agentshroud.sh, check-vendor-compat.sh.',
  h='scripts/', st='configured', src=['scripts/post-deploy-check.sh', 'scripts/emergency-rollback.sh'],
  files=['scripts/deploy.sh', 'scripts/deploy-gateway.sh', 'scripts/post-deploy-check.sh', 'scripts/emergency-rollback.sh', 'scripts/canary-deploy.sh', 'scripts/canary-cron.sh', 'scripts/update-agentshroud.sh', 'scripts/check-vendor-compat.sh', 'scripts/smoke.sh', 'scripts/smoke.d/'])
C('rollback-tags', 'Rollback anchor tags', 'store', 'A git tag made on main before every production deploy, so it can be rolled back.', 'Tags pre-deploy-<UTC>; latest: %s.' % (sh('git tag -l "pre-deploy-*" --sort=-creatordate').split('\n')[0]),
  h='git', st='running', c='verified', src=['command: git tag -l pre-deploy-*'])
C('release-tags', 'Release tags', 'store', 'Version tags that mark releases.', 'Latest: %s.' % sh('git tag -l "v*" --sort=-v:refname').split('\n')[0], v=sh('git tag -l "v*" --sort=-v:refname').split('\n')[0], h='git', st='running',
  src=['command: git tag -l v*'])
for f in sorted(x for x in FILES if x.startswith('scripts/')):
    if f in claims or any(f.startswith(k) for k in claims if k.endswith('/')): continue
    n = os.path.basename(f)
    C('scr-' + re.sub(r'[^a-z0-9]+', '-', n.lower()), n, 'script', 'A helper script in the repo.', f, h='scripts/', st='installed', src=[f], files=[f], tag='script')
C('scan-rules', 'Scanner rules', 'config', 'Rules for the secret, code and image scanners and for the git hooks.', '.semgrep.yml, .gitleaks.toml, gitleaks.toml, .trivyignore(.yaml), .secrets.baseline, .pre-commit-config.yaml, .gitguardian.yaml, .gitallowed, .gitleaksignore.',
  h='repo root', st='configured', src=['.semgrep.yml', '.pre-commit-config.yaml'], files=['.semgrep.yml', '.gitleaks.toml', 'gitleaks.toml', '.trivyignore', '.trivyignore.yaml', '.secrets.baseline', '.pre-commit-config.yaml', '.gitguardian.yaml', '.gitallowed', '.gitleaksignore', '.flake8', '.dockerignore', '.gitignore'])
C('build-files', 'Build files', 'config', 'Makefile and Nix flake for building and the development shell.', 'Makefile, flake.nix.', h='repo root', st='configured', src=['Makefile', 'flake.nix'], files=['Makefile', 'flake.nix', 'src/'])
C('smoke-tests', 'Start-up smoke tests', 'test', 'Quick checks that a freshly started stack works.', 'tests/startup_smoke + scripts/smoke.d.', h='tests/', st='installed', src=['tests/startup_smoke/'], files=['tests/'])
C('graphify', 'Knowledge graph (graphify-out)', 'store', 'A pre-built map of every code symbol so people and agents can answer questions without re-reading the code.',
  'graphify-out/ (committed, ~%d files); refreshed with /graphify . --update --obsidian.' % sum(1 for f in FILES if f.startswith('graphify-out/')), h='graphify-out/', st='running', src=['graphify-out/GRAPH_REPORT.md', loc('CLAUDE.md', 'GRAPHIFY')], files=['graphify-out/'])

# ---- AI tooling and docs
C('claude-md', 'CLAUDE.md', 'instructions', 'The rule book for AI coding agents working in this repo (no stubs, prove outcomes, weekly upgrades).', 'Repo-root CLAUDE.md; AGENTS.md and .github/copilot-instructions.md for other tools.',
  h='repo root', st='configured', src=['CLAUDE.md'], files=['CLAUDE.md', 'AGENTS.md', 'opencode.json', '.crush.json', '.gemini/', '.codex/', '.pi/', '.grok/'])
for d, nm in (('.github/agents/', 'Agent roles (GitHub copy)'), ('.agents/agents/', 'Agent roles (.agents)'), ('.cursor/agents/', 'Agent roles (Cursor copy)'), ('.omp/agents/', 'Agent roles (omp copy)'), ('.opencode/agents/', 'Agent roles (OpenCode copy)')):
    n = sum(f.startswith(d) for f in FILES)
    C('ad-' + d.strip('./').split('/')[0], nm, 'instructions', 'Role definitions for helper AI agents (reviewer, tester, security...). The same %d files are copied into five folders.' % n, d, h=d, st='configured', src=[d], files=[d], tag='agentdefs')
claims.update({'.cursor/mcp.json': 'mcp-config', '.omp/mcp.json': 'mcp-config'})
C('agent-skills', 'Coding-agent skills', 'skill', 'Skills for the coding assistants (TDD, code review, release gate, security scanner and %d more).' % len({f.split('/')[2] for f in FILES if f.startswith('.agents/skills/')}),
  '.agents/skills/ and .agents/plugins/.', h='.agents/', st='configured', src=['.agents/skills/'], files=['.agents/skills/', '.agents/plugins/'])
C('llm-settings', 'Shared AI tool settings', 'config', 'Shared settings, hooks and set-up scripts synced to every AI tool and into both bots.', '.llm_settings/ (canonical copy lives in ~/.llm_settings).', h='.llm_settings/', st='configured',
  src=['.llm_settings/WORKFLOW.md'], files=['.llm_settings/'])
C('claude-hooks', 'Claude Code hooks', 'config', 'Hooks that block credential reads and commits to main, format Python and run related tests.', '.claude/settings.json + .claude/scripts/claude-hooks/*.sh.', h='.claude/', st='configured',
  src=['.claude/settings.json'], files=['.claude/'])
mcpj = json.loads(read('.mcp.json') or '{}').get('mcpServers', {})
C('mcp-config', 'MCP servers for coding tools', 'config', 'The connected tools the coding assistants can use here: %s.' % ', '.join(mcpj), 'Repo .mcp.json; the wrapper scripts it points to under .llm_settings/mcp-servers/ are not in the repo.',
  h='.mcp.json', st='configured', src=['.mcp.json'], files=['.mcp.json'])
C('readme', 'README and guides', 'doc', 'The project overview, quick reference, contributing guide and security policy.', 'README.md, CHEATSHEET.md, CONTRIBUTING.md, SECURITY.md, LICENSE.', h='repo root', st='configured',
  src=['README.md'], files=['README.md', 'CHEATSHEET.md', 'CONTRIBUTING.md', 'SECURITY.md', 'LICENSE'])
C('changelog', 'CHANGELOG', 'doc', 'The list of changes per release.', 'Newest released section: %s.' % (re.findall(r'^## \[(\d[^\]]*)\]', read('CHANGELOG.md'), re.M) or ['?'])[0], h='CHANGELOG.md', st='configured', src=['CHANGELOG.md'], files=['CHANGELOG.md'])
C('branding', 'Branding', 'doc', 'Logos, icons, colours and brand rules.', 'branding/ + BRAND.md; trademark notices.', h='branding/', st='configured', src=['BRAND.md'], files=['branding/', 'BRAND.md'])
for f in sorted(x for x in FILES if x.startswith('docs/architecture/adr/')):
    n = os.path.basename(f)[:-3]; t = (re.search(r'^# (.+)$', read(f), re.M) or [0, n])[1]
    C('adr-' + n.split('-')[1], t, 'doc', 'A recorded design decision.', f, h='docs/architecture/adr/', st='configured', src=[f], files=[f], tag='adr')
for sub in sorted({f.split('/')[1] for f in FILES if f.startswith('docs/') and f.count('/') >= 2}):
    n = sum(f.startswith('docs/%s/' % sub) for f in FILES)
    C('doc-' + sub, 'docs/' + sub, 'doc', 'Project documents: %s (%d files).' % (sub.replace('-', ' '), n), 'docs/%s/' % sub, h='docs/%s/' % sub, st='configured', src=['docs/%s/' % sub], files=['docs/%s/' % sub], tag='docs')
claims.update({f: 'readme' for f in FILES if f.startswith('docs/') and f.count('/') == 1})

# ---------------- connections ----------------
S = loc
# entry points
E('owner', 'telegram-app', 'uses', 'chats with the bots', src=svc_src('openclaw'))
E('owner', 'shortcuts', 'uses', 'shares content from iPhone', c='reported', src='shortcuts/README.md')
E('owner', 'browser-ext', 'uses', 'sends pages from the browser', src='browser-extension/background.js')
E('owner', 'esp32', 'uses', 'talks to it', c='reported', src='firmware/voice-terminal/')
E('owner', 'conduit', 'uses', 'chats with Hermes', c='reported', src='INCIDENT-2026-10-16-conduit-and-stability.md')
E('owner', 'hosted-agents', 'uses', 'asks Claude and other hosted assistants', c='reported', src='docs/inbound-mcp-edge/vendors.md')
E('owner', 'soc', 'uses', 'opens the dashboards and approves', src=S('gateway/web/management.py', 'Management'))
E('owner', 'rust-cli', 'uses', 'runs commands', c='inferred', src='cli/Cargo.toml')
E('telegram-app', 'tg-api', 'sends-to', 'messages go to Telegram', src=S('gateway/proxy/telegram_proxy.py', 'api.telegram.org'))
E('shortcuts', 'tailscale', 'connects-over', 'HTTPS over the tailnet', c='reported', src='shortcuts/README.md')
E('shortcuts', 'forward', 'calls', 'POST /forward with a Bearer token', c='reported', src=S('shortcuts/README.md', 'POST <gateway>/forward'))
E('browser-ext', 'forward', 'calls', 'POST /forward', src=S('browser-extension/background.js', '/forward'))
E('esp32', 'funnel-443', 'connects-over', 'public path /voice', src='command: tailscale serve status --json')
E('conduit', 'funnel-443', 'connects-over', 'public path /hermes', c='reported', src='command: tailscale serve status --json')
E('rust-cli', 'gw-app', 'calls', 'gateway API', c='inferred', src='cli/Cargo.toml')
E('slack-ws', 'slack-api', 'sends-to', 'workspace events', c='inferred', src=S('gateway/proxy/slack_proxy.py', 'Socket Mode'))
E('hosted-agents', 'edge-funnel', 'calls', 'MCP over the public internet', src='docker/edge-funnel/serve.json')
# edge
E('funnel-443', 'tailscale', 'runs-on', 'served by marvin\u2019s Tailscale', src='command: tailscale serve status --json')
E('funnel-443', 'hermes-dash', 'proxies-to', '/ and /hermes -> :8080/hermes-dashboard', src='command: tailscale serve status --json')
E('funnel-443', 'voice-gw', 'proxies-to', '/voice and /health -> :8765', src='command: tailscale serve status --json')
E('tailscale', 'gateway', 'exposes', 'tailnet HTTPS ports (8080, 18789, 8642, 9119...)', src='command: tailscale serve status --json')
E('tailscale', 'marvin', 'runs-on', 'tailscaled on the host', src=S('scripts/tailscale-serve.sh', 'persist'))
E('edge-funnel', 'mcp-edge', 'proxies-to', '/mcp, /authorize, /token, /register', src='docker/edge-funnel/serve.json')
E('edge-funnel', 'sec:edge_funnel_authkey', 'authenticates-with', 'joins Tailscale', src=svc_src('agentshroud-edge-funnel'))
E('mcp-edge', 'edge-auth', 'calls', 'checks OAuth and JWT', src=S('gateway/inbound_edge/edge_app.py', 'TokenRejected|edge_jwt'))
E('mcp-edge', 'edge-svc', 'proxies-to', 'POST /rpc on the gateway', src=S('gateway/inbound_edge/edge_app.py', 'class GatewayClient'))
E('mcp-edge', 'sec:edge_gateway_token', 'authenticates-with', 'proves itself to the gateway', src=svc_src('agentshroud-mcp-edge'))
E('edge-auth', 'sec:edge_signing_key', 'authenticates-with', 'signs tokens', src=svc_src('gateway'))
E('voice-gw', 'forward', 'calls', 'passes spoken requests to agents', src=S('voice_gateway/server.py', '/forward'))
E('voice-gw', 'sec:voice_gateway_token', 'authenticates-with', 'device token', src=svc_src('voice-gateway'))
E('voice-gw', 'sec:gateway_password', 'authenticates-with', 'gateway token', src=svc_src('voice-gateway'))
# gateway internals
for m in ('gw-app', 'forward', 'router', 'pipeline', 'tg-proxy', 'slack-proxy', 'llm-proxy', 'mcp-proxy', 'egress', 'dns-filter', 'ssh-proxy', 'approvals', 'edge-svc', 'edge-auth', 'soc', 'hermes-dash', 'canvas',
          'falco', 'fluentbit', 'trivy', 'cosign', 'syft', 'slsa', 'falcoctl', 'docker-cli', 'op-cli', 'clamav', 'openscap', 'gw-runtime', 'gw-cli', 'gw-tools', 'gw-utils', 'gw-skills'):
    E(m, 'gateway', 'runs-on', 'runs inside the gateway container', src='gateway/Dockerfile')
E('edge-auth', 'mcp-edge', 'runs-on', 'also runs inside the MCP edge container', src='docker/mcp-edge/Dockerfile')
for cid, c in list(comps.items()):
    if c['tag'] in ('security', 'proxy'): E(cid, 'gateway', 'runs-on', 'runs inside the gateway container', src=c['sources'][0])
    if c['tag'] == 'lib': E('gateway', cid, 'depends-on', 'Python package', src=c['sources'][0])
    if c['tag'] == 'route':
        f = c['attributes']['file']
        owner = {'gateway/ingest_api/routes/forward.py': 'forward', 'gateway/ingest_api/routes/approval.py': 'approvals', 'gateway/inbound_edge/routes.py': 'edge-svc', 'gateway/inbound_edge/edge_app.py': 'mcp-edge',
                 'gateway/soc/router.py': 'soc'}.get(f, 'soc' if f.startswith('gateway/web/') else 'gw-app')
        E(cid, owner, 'served-by', 'answered by this part', src=c['sources'][0])
E('forward', 'router', 'calls', 'resolve_target, forward_to_agent', src=S('gateway/ingest_api/routes/forward.py', 'resolve_target'))
E('forward', 'pipeline', 'calls', 'process_inbound', src=S('gateway/ingest_api/routes/forward.py', 'process_inbound'))
E('forward', 'ledger', 'writes', 'ledger.record', src=S('gateway/ingest_api/routes/forward.py', 'ledger.record'))
E('forward', 'approvals', 'calls', 'unknown e-mail recipients queued', src=S('gateway/ingest_api/routes/forward.py', 'approval_queue.submit'))
E('router', 'openclaw', 'delivers-to', 'POST :18789/v1/chat/completions', src=S('agentshroud.yaml.example', 'chat_path: /v1/chat/completions'))
E('router', 'hermes', 'delivers-to', 'POST :8642/v1/chat/completions', src=S('agentshroud.yaml.example', 'port: 8642'))
E('router', 'yaml-config', 'configured-by', 'bots registry', src=S('agentshroud.yaml.example', '^bots:'))
E('router', 'sec:gateway_password', 'authenticates-with', 'OpenClaw operator token', src=S('agentshroud.yaml.example', 'api_key_secret'))
E('pipeline', 'audit-db', 'writes', 'hash-chained audit entries', src=S('gateway/ingest_api/routes/forward.py', 'audit_hash'))
E('pipeline', 'approvals', 'calls', 'queue_for_approval', src=S('gateway/ingest_api/routes/forward.py', 'queued_for_approval'))
for m in ('sec-prompt_guard', 'sec-pii_sanitizer', 'sec-trust_manager', 'sec-egress_filter', 'sec-context_guard'):
    if m in comps: E('pipeline', m, 'calls', 'security check', c='inferred', src='gateway/proxy/pipeline.py')
E('tg-proxy', 'pipeline', 'calls', 'scans inbound and outbound chat', src=S('gateway/proxy/telegram_proxy.py', 'Inbound'))
E('tg-proxy', 'tg-api', 'proxies-to', 'api.telegram.org', src=S('gateway/proxy/telegram_proxy.py', 'api.telegram.org'))
E('tg-proxy', 'replay-db', 'writes', 'recent updates', c='inferred', src='gateway/proxy/telegram_replay.py')
E('tg-proxy', 'approvals', 'calls', 'sends Approve / Deny buttons', src=S('gateway/proxy/telegram_proxy.py', 'callback_data'))
E('slack-proxy', 'slack-api', 'proxies-to', 'chat.postMessage etc.', src=S('gateway/proxy/slack_proxy.py', 'chat.postMessage'))
E('slack-proxy', 'sec:slack_bot_token', 'authenticates-with', 'injects the bot token', src=S('gateway/proxy/slack_proxy.py', 'injects'))
E('llm-proxy', 'anthropic', 'proxies-to', 'Claude API', src=S('gateway/proxy/llm_proxy.py', 'ANTHROPIC_API_BASE ='))
E('llm-proxy', 'openai', 'proxies-to', 'OpenAI API', src=S('gateway/proxy/llm_proxy.py', 'OPENAI_API_BASE ='))
E('llm-proxy', 'gemini', 'proxies-to', 'Gemini via /v1beta', src=S('gateway/proxy/llm_proxy.py', 'GOOGLE_API_BASE ='))
for m in ('ollama', 'lmstudio', 'mlxlm', 'fieldfare', 'rapidmlx', 'omlx'):
    E('llm-proxy', m, 'proxies-to', 'local model failover', src=comps[m]['sources'][0])
E('llm-proxy', 'sec:anthropic_oauth_token', 'authenticates-with', 'Claude sign-in', src=svc_src('gateway'))
E('llm-proxy', 'sec:openai_api_key', 'authenticates-with', 'OpenAI key', src=svc_src('gateway'))
E('llm-proxy', 'sec:google_api_key', 'authenticates-with', 'Gemini key', src=svc_src('gateway'))
E('llm-proxy', 'audit-db', 'writes', 'failover events', c='inferred', src=S('gateway/proxy/llm_proxy.py', 'AuditChain'))
E('mcp-proxy', 'yaml-config', 'configured-by', 'mcp_proxy and mcp_policy', src=S('agentshroud.yaml.example', '^mcp_policy:'))
E('mcp-proxy', 'audit-db', 'writes', 'tool-call audit', c='inferred', src='gateway/proxy/mcp_audit.py')
E('egress', 'approvals', 'calls', 'new website -> owner approval', src=S('gateway/ingest_api/main.py', 'egress/\\{request_id\\}/approve'))
E('egress', 'yaml-config', 'configured-by', 'allowed_domains', src=S('agentshroud.yaml.example', 'allowed_domains'))
E('egress', 'brave', 'proxies-to', 'Hermes web search', src=S('agentshroud.yaml.example', 'api.brave.com'))
E('egress', 'nous', 'proxies-to', 'Hermes services', src=S('agentshroud.yaml.example', 'nousresearch'))
E('egress', 'github', 'proxies-to', 'GitHub API for the bots', c='inferred', src='agentshroud.yaml.example')
E('ssh-proxy', 'yaml-config', 'configured-by', 'ssh hosts and denied commands', src=S('agentshroud.yaml.example', '^ssh:'))
E('ssh-proxy', 'lab-hosts', 'calls', 'runs allowed commands on lab hosts', c='reported', src=S('agentshroud.yaml.example', '^ssh:'))
E('approvals', 'approvals-db', 'writes', 'ApprovalStore', src=S('gateway/ingest_api/lifespan.py', 'ApprovalStore'))
E('approvals', 'approvals-db', 'reads', 'reloads waiting items after a restart', c='inferred', src=S('gateway/approval_queue/store.py', 'persist approval items'))
E('forward', 'sec:gateway_password', 'authenticates-with', 'Bearer token checked against GATEWAY_AUTH_TOKEN_FILE', src=S(CMP, 'GATEWAY_AUTH_TOKEN_FILE'))
E('approvals', 'tg-proxy', 'calls', 'notifies the owner in Telegram', c='inferred', src=S('gateway/proxy/telegram_proxy.py', 'callback'))
E('approvals', 'soc', 'sends-to', 'live list over /ws/approvals', src=S('gateway/ingest_api/routes/approval.py', '/ws/approvals'))
E('edge-svc', 'pipeline', 'calls', 'reuses the P0-P6 modules', src=S('gateway/inbound_edge/__init__.py', 'P0'))
E('edge-svc', 'approvals', 'calls', 'write calls get an approval ticket', src=S('gateway/inbound_edge/descriptors.py', 'approval_ticket'))
E('edge-svc', 'edge-store', 'writes', 'clients, tickets, budgets', c='inferred', src='gateway/inbound_edge/store.py')
E('edge-svc', 'obsidian', 'writes', 'vault_* tools', src=S('gateway/inbound_edge/service.py', 'OBSIDIAN_URL'))
E('edge-svc', 'obsidian', 'reads', 'vault_read, vault_search, vault_tasks', src=S('gateway/inbound_edge/service.py', 'OBSIDIAN_URL'))
E('edge-svc', 'sec:obsidian_api_key', 'authenticates-with', 'Obsidian REST key', src=S('gateway/inbound_edge/service.py', 'obsidian_api_key'))
E('edge-svc', 'searxng', 'calls', 'lab_search', src=S('gateway/inbound_edge/service.py', 'SEARXNG'))
E('edge-svc', 'pke-feeds', 'reads', 'pke_status', src=S('gateway/inbound_edge/service.py', 'PKE_FEEDS'))
E('edge-svc', 'hermes', 'delivers-to', 'delegate_to_hermes', src=S('gateway/inbound_edge/facades.py', 'hermes_session_id'))
E('soc', 'approvals', 'calls', 'approve / deny', src=S('gateway/soc/router.py', 'approve'))
E('soc', 'audit-db', 'reads', 'reports', c='inferred', src='gateway/soc/router.py')
E('hermes-dash', 'hermes', 'proxies-to', 'Hermes dashboard :9119', src=S('gateway/ingest_api/main.py', 'hermes-dashboard'))
E('canvas', 'openclaw', 'proxies-to', 'canvas pages', src='gateway/proxy/canvas_proxy.py')
E('falco', 'gateway', 'watches', 'container behaviour', src=S('gateway/Dockerfile', 'FALCO'))
E('fluentbit', 'wazuh-mgr', 'sends-to', 'security logs', c='inferred', src='docker/fluent-bit/')
E('clamav', 'vol-clamav-db', 'reads', 'virus signatures', src=S(CMP, 'clamav-db'))
E('trivy', 'registries', 'calls', 'vulnerability database', c='inferred', src='gateway/Dockerfile')
E('op-cli', 'onepassword', 'calls', 'reads bot credentials', src=S(CMP, '1password_bot_email'))
E('sec-drift_detector' if 'sec-drift_detector' in comps else 'gw-app', 'drift-db', 'writes', 'expected settings', src=S('gateway/ingest_api/lifespan.py', 'drift.db'))
E('gateway', 'healthchecks', 'calls', 'alive pings', src=S(CMP, 'gateway_healthchecks_url'))
E('gw-app', 'ledger', 'reads', 'GET /ledger', src=S('gateway/ingest_api/main.py', '"/ledger"'))
E('gw-runtime', 'sock-proxy', 'calls', 'container control', c='inferred', src='gateway/runtime/docker_engine.py')
E('gw-tests', 'gw-app', 'tests', 'pytest', src='gateway/tests/')
# agents
for bot in ('openclaw', 'hermes'):
    E(bot, 'llm-proxy', 'calls-model', 'all AI requests go through the gateway /v1', src=svc_src(bot))
    E(bot, 'tg-proxy', 'proxies-to', 'Telegram via /telegram-api', src=S('gateway/proxy/telegram_proxy.py', 'http://gateway:8080/telegram-api'))
    E(bot, 'egress', 'proxies-to', 'web traffic through the gateway', src=S(CMP, 'HTTP_PROXY|HTTPS_PROXY'))
    E(bot, 'dns-filter', 'calls', 'address lookups', c='inferred', src='docker-compose.secure.yml')
    E(bot, 'ssh-proxy', 'calls', 'agentshroud-ssh-exec.sh -> /ssh/exec', src='docker/scripts/agentshroud-ssh-exec.sh')
    E(bot, 'sock-proxy', 'calls', 'helper containers', src=svc_src(bot))
    E(bot, 'healthchecks', 'calls', 'alive pings', src=S(CMP, '%s_healthchecks_url' % bot))
    E(bot, 'gateway', 'depends-on', 'compose depends_on', src=svc_src(bot))
    E(bot, 'versions-env', 'configured-by', 'version pin', src='docker/versions.env')
    E(bot, 'prod-stack', 'runs-on', 'part of the production stack', src=svc_src(bot))
    E(bot, 'onepassword', 'authenticates-with', 'bot credentials at run time', src=S(CMP, '1password_bot_email'))
E('openclaw', 'mcp-proxy', 'calls', 'tool calls through the MCP proxy', src=S('docker/scripts/mcp-proxy-wrapper.js', 'mcp|MCP'))
E('openclaw', 'slack-proxy', 'proxies-to', 'Slack posts via /slack-api', src=S('gateway/proxy/slack_proxy.py', 'SLACK_API_BASE_URL'))
E('openclaw', 'slack-api', 'calls', 'Socket Mode events (direct)', src=S('gateway/proxy/slack_proxy.py', 'Socket Mode'))
E('openclaw', 'gh-mcp', 'calls', 'GitHub tools', c='inferred', src='command: docker ps (container names)')
E('openclaw', 'oc-config', 'configured-by', 'apply-patches.js, AGENTS.md', src='docker/config/openclaw/apply-patches.js')
E('hermes', 'hm-config', 'configured-by', 'SOUL.md, agents', src='docker/config/hermes/SOUL.md')
E('openclaw', 'bot-skills', 'loads', 'skills', src='docker/config/openclaw/skills/')
E('hermes', 'bot-skills', 'loads', 'skills', src='docker/config/hermes/skills/')
E('openclaw', 'bot-scripts', 'loads', 'start-agentshroud.sh', src='docker/scripts/start-agentshroud.sh')
E('gh-mcp', 'github', 'calls', 'GitHub API', c='inferred', src='command: docker ps')
E('gh-mcp', 'sock-proxy', 'runs-on', 'started through the socket proxy', c='inferred', src='command: docker ps')
for cid, c in comps.items():
    if c['type'] == 'skill' and cid.startswith(('sk-', 'skc-')): E('openclaw', cid, 'loads', 'skill', src=c['sources'][0])
# secrets mounted per service (compose)
svc_comp = {'gateway': 'gateway', 'openclaw': 'openclaw', 'hermes': 'hermes', 'voice-gateway': 'voice-gw', 'agentshroud-mcp-edge': 'mcp-edge', 'agentshroud-edge-funnel': 'edge-funnel'}
done = {(e['from'], e['to']) for e in edges}
for s, names in svc_secrets.items():
    for n in names:
        if s in svc_comp and (svc_comp[s], 'sec:' + n) not in done: E(svc_comp[s], 'sec:' + n, 'authenticates-with', 'mounted at /run/secrets/' + n, src=svc_src(s))
# volumes and networks
svc_comp.update({'wazuh-manager': 'wazuh-mgr', 'wazuh-agent': 'wazuh-agent', 'docker-socket-proxy': 'sock-proxy'})
for s, v in COMPOSE['services'].items():
    for m in v.get('volumes', []) or []:
        src_ = m.split(':')[0] if isinstance(m, str) else m.get('source')
        if 'vol-' + str(src_) in comps and s in svc_comp: E(svc_comp[s], 'vol-' + src_, 'stores-data-in', 'mounted at ' + ((m.split(':')[1] if ':' in m else m) if isinstance(m, str) else str(m.get('target', ''))), src=svc_src(s))
    for n in v.get('networks', []) or []:
        if s in svc_comp: E(svc_comp[s], 'net-' + n, 'connects-over', 'Docker network', src=svc_src(s))
for st_ in ('ledger', 'approvals-db', 'audit-db', 'drift-db', 'replay-db', 'edge-store'):
    E(st_, 'vol-gateway-data', 'stores-data-in', 'file on the gateway data volume', c='inferred', src=S(CMP, 'gateway-data'))
# security sidecars
st, why = live('agentshroud-wazuh-manager')
C('wazuh-mgr', 'Wazuh manager', 'container', 'Collects security events from the agents and the gateway and raises alerts.', 'wazuh/wazuh-manager image; isolated network. Live: %s. Needs `wazuh-control start` after a VM restart (reported).' % why,
  v=COMPOSE['services']['wazuh-manager']['image'].split(':')[-1], h='marvin \u00b7 Docker', st=st, src=[svc_src('wazuh-manager'), 'command: docker ps'])
st, why = live('agentshroud-wazuh-agent')
C('wazuh-agent', 'Wazuh agent', 'container', 'Watches files and logs and reports to the Wazuh manager. It runs in its own container so it can drop root rights safely.',
  'docker/wazuh-agent/Dockerfile (WAZUH_VERSION %s); split out of the gateway on 2026-09-06. Live: %s.' % (arg('WAZUH_VERSION', 'docker/wazuh-agent/Dockerfile'), why),
  v=AV, h='marvin \u00b7 Docker', st=st, src=[svc_src('wazuh-agent'), 'command: docker ps'], files=['docker/wazuh-agent/'])
E('wazuh-agent', 'wazuh-mgr', 'sends-to', 'security events', src=svc_src('wazuh-agent'))
E('wazuh-agent', 'gateway', 'watches', 'files and logs', src=svc_src('wazuh-agent'))
# hosting
for cid in ('gateway', 'mcp-edge', 'edge-funnel', 'voice-gw', 'sock-proxy', 'wazuh-mgr', 'wazuh-agent'):
    E(cid, 'prod-stack', 'runs-on', 'part of the production stack', src=svc_src({'mcp-edge': 'agentshroud-mcp-edge', 'edge-funnel': 'agentshroud-edge-funnel', 'voice-gw': 'voice-gateway', 'sock-proxy': 'docker-socket-proxy', 'wazuh-mgr': 'wazuh-manager', 'wazuh-agent': 'wazuh-agent'}.get(cid, cid)))
E('gh-mcp', 'colima', 'runs-on', 'Docker in Colima', src='command: docker ps')
E('prod-stack', 'colima', 'runs-on', 'Docker in the Colima VM', src='command: colima list')
E('dev-stack', 'colima', 'runs-on', 'its own Docker under the agentshroud-bot account', c='reported', src='docker/docker-compose.agentshroud-bot.marvin.yml')
E('colima', 'marvin', 'runs-on', 'virtual machine on the Mac', src='command: colima list')
for m in ('ollama', 'lmstudio', 'mlxlm', 'fieldfare', 'rapidmlx', 'omlx', 'obsidian'): E(m, 'marvin', 'runs-on', 'host process', src=comps[m]['sources'][0])
E('prod-stack', 'compose', 'configured-by', 'docker/docker-compose.yml', src=CMP)
E('prod-stack', 'yaml-config', 'configured-by', 'agentshroud.yaml', src='agentshroud.yaml.example')
E('dev-stack', 'compose', 'configured-by', 'base file plus the agentshroud-bot override', src='docker/docker-compose.agentshroud-bot.marvin.yml')
E('lab-hosts', 'compose', 'configured-by', 'override files', src='docker/docker-compose.agentshroud-bot.trillian.yml')
E('launchd', 'colima', 'starts', 'at boot', src='scripts/launchd/com.agentshroud.colima-autostart.plist')
E('launchd', 'sunday-launcher', 'starts', 'Sunday 06:00', src=S('scripts/launchd/com.agentshroud.sunday-upgrade.plist', 'Hour'))
E('launchd', 'marvin', 'runs-on', 'macOS launchd', src='scripts/launchd/')
# build and release
E('github', 'wf-ci', 'starts', 'push and pull request', src='.github/workflows/ci.yml')
E('github', 'wf-security-scan', 'starts', 'push and pull request', src='.github/workflows/security-scan.yml')
E('github', 'wf-release', 'starts', 'version tag pushed', src='.github/workflows/release.yml')
E('github', 'wf-pages', 'starts', 'push to main', src='.github/workflows/pages.yml')
E('github', 'wf-update-cve-page', 'starts', 'daily 11:30 UTC', src=S('.github/workflows/update-cve-page.yml', 'cron'))
E('github', 'wf-block-destructive-branch', 'starts', 'pull request', src='.github/workflows/block-destructive-branch.yml')
E('wf-ci', 'gw-tests', 'tests', 'pytest on 3.11 and 3.13, coverage gate 84%', src=S('.github/workflows/ci.yml', 'cov-fail-under'))
E('wf-ci', 'smoke-tests', 'tests', 'smoke-static', src='.github/workflows/ci.yml')
E('wf-ci', 'scan-rules', 'configured-by', 'gitleaks, lint rules', src='.github/workflows/ci.yml')
E('wf-security-scan', 'scan-rules', 'configured-by', 'semgrep, trivy rules', src='.github/workflows/security-scan.yml')
E('wf-security-scan', 'gateway', 'scans', 'Trivy, Semgrep, pip-audit, image signing', src='.github/workflows/security-scan.yml')
E('wf-security-scan', 'mcp-edge', 'scans', 'edge image job', src=S('.github/workflows/security-scan.yml', 'edge'))
E('wf-release', 'release-tags', 'reads', 'on tags', src='.github/workflows/release.yml')
E('wf-release', 'gateway', 'builds', 'docker build (push commented out)', src=S('.github/workflows/release.yml', 'commented out'))
E('wf-update-cve-page', 'cve-triage', 'starts', 'sync + page generation', src='.github/workflows/update-cve-page.yml')
E('sunday-launcher', 'sunday-prompt', 'loads', 'session instructions', src=S('scripts/sunday-upgrade.sh', 'prompts/sunday-upgrade.md'))
E('sunday-launcher', 'sunday-apply', 'starts', '--env dev, then --env prod', src='scripts/sunday-upgrade.sh')
E('sunday-launcher', 'anthropic', 'calls-model', 'Claude Code session', c='inferred', src='scripts/sunday-upgrade.sh')
E('sunday-launcher', 'hermes', 'sends-to', 'report delivered by the Hermes cron to Telegram', src=S('scripts/sunday-upgrade.sh', 'Sunday Upgrade Report'))
E('sunday-apply', 'discover', 'calls', 'find newest releases', c='inferred', src='scripts/discover_upstream_versions.py')
E('sunday-apply', 'versions-env', 'writes', 'bumps pins', src=S('scripts/sunday-upgrade-apply.sh', 'versions.env'))
E('sunday-apply', 'trivy', 'calls', 'scan gate', src=S('scripts/sunday-upgrade-apply.sh', 'scan'))
E('sunday-apply', 'reports', 'writes', 'handoff JSON + report', src=S('scripts/sunday-upgrade-apply.sh', 'handoff'))
E('sunday-apply', 'reports', 'reads', 'prod requires today\u2019s dev PASS', src=S('scripts/sunday-upgrade-apply.sh', 'no dev PASS'))
E('sunday-apply', 'dev-stack', 'deploys', 'rebuild + soak in dev', src=S('scripts/sunday-upgrade-apply.sh', '--env dev'))
E('sunday-apply', 'prod-stack', 'deploys', 'rebuild + verify in prod', src=S('scripts/sunday-upgrade-apply.sh', 'Usage'))
E('sunday-apply', 'rollback-tags', 'writes', 'rollback images / anchors', c='reported', src='reports/')
E('sunday-apply', 'cve-triage', 'calls', 'gateway-side mitigation check', c='inferred', src='scripts/triage-cve-mitigations.py')
E('asb', 'prod-stack', 'deploys', 'build + compose up (project agentshroud)', src=S('scripts/asb', 'PROJECT="agentshroud"'))
E('asb', 'dev-stack', 'deploys', 'build + compose up (project agentshroud-bot)', src=S('scripts/asb', 'PROJECT="agentshroud-bot"'))
E('asb', 'compose', 'reads', 'compose file', src='scripts/asb')
E('asb', 'onepassword', 'authenticates-with', 'extracts secrets into ~/.agentshroud', c='reported', src='scripts/asb')
E('asb', 'versions-env', 'reads', 'version pins', src='docker/versions.env')
E('deploy-scripts', 'prod-stack', 'deploys', 'deploy, post-deploy check, rollback', src='scripts/post-deploy-check.sh')
E('deploy-scripts', 'rollback-tags', 'writes', 'pre-deploy-<UTC> tag', c='reported', src='command: git tag -l pre-deploy-*')
E('discover', 'github', 'calls', 'release lookups', c='inferred', src='scripts/discover_upstream_versions.py')
E('cve-triage', 'reports', 'writes', 'CVE registry and page', c='inferred', src='scripts/generate-cve-page.py')
E('graphify', 'github', 'stores-data-in', 'committed to the repo', src=S('CLAUDE.md', 'committed to this repo'))
E('claude-md', 'graphify', 'instructs', 'query the graph first', src=S('CLAUDE.md', 'Query before you grep'))
E('claude-md', 'sunday-launcher', 'instructs', 'weekly upgrades rules', src=S('CLAUDE.md', 'WEEKLY UPGRADES'))
E('claude-hooks', 'claude-md', 'configured-by', 'enforces repo rules', src='.claude/settings.json')
E('llm-settings', 'bot-skills', 'syncs-to', 'skills synced into both bots', c='reported', src='scripts/sync-llm-settings.sh')
E('mcp-config', 'github', 'calls', 'github-agentshroud MCP server', src='.mcp.json')
for cid, c in comps.items():
    if c['tag'] == 'agentdefs' and cid != 'ad-agents': E(cid, 'ad-agents', 'syncs-to', 'duplicate copy of the same role files', c='inferred', src=c['sources'][0])
    if c['tag'] == 'adr': E(cid, 'gateway', 'instructs', 'design decision for the gateway', c='reported', src=c['sources'][0])
    if c['tag'] == 'secret' and cid.startswith('sec:') and comps[cid]['status'] == 'configured': E(cid, 'asb', 'configured-by', 'written by asb from 1Password', c='reported', src='scripts/asb')

# ---------------- workflows ----------------
WF = [
 dict(id='forward', t='Send content to an agent', d='A shortcut or the browser extension hands content to OpenClaw or Hermes through the gateway /forward endpoint.', steps=[
  ('shortcuts', 'POST <gateway>/forward with Authorization: Bearer <token> over the tailnet (shortcuts/README.md).', 'You share text, a link or a voice note from your iPhone with an AgentShroud shortcut.'),
  ('tailscale', 'Tailnet HTTPS to marvin:8080 (tailnet only).', 'It travels over your private Tailscale network to marvin; nothing is public.'),
  ('forward', 'forward.py: auth_dep constant-time Bearer check against the gateway_password secret (GATEWAY_AUTH_TOKEN_FILE), then _process_inbound.', 'The gateway checks the sender\u2019s token.'),
  ('router', 'router.resolve_target(request) picks the bot from the bots registry (default OpenClaw).', 'It decides which agent should get it: OpenClaw by default, or Hermes when asked.'),
  ('pipeline', 'pipeline.process_inbound: PromptGuard, PII sanitizer, TrustManager, audit hash chain.', 'The content is scanned for hidden instructions and personal data, and the check is logged.'),
  ('approvals', 'If pipeline_result.queued_for_approval: return 202 with approval_id.', 'If anything needs your say-so, it waits in the approval queue and you get a 202 "queued" reply.'),
  ('openclaw', 'router.forward_to_agent: POST {bot.url}/v1/chat/completions (OpenClaw :18789 or Hermes :8642).', 'The cleaned content is delivered to the agent: OpenClaw here, or Hermes if it was chosen.'),
  ('ledger', 'ledger.record(...): content hash, forwarded_to; undelivered -> 502 with delivered:false.', 'The hand-over is recorded with a fingerprint. If the agent could not be reached you get an error, never a false "done".')]),
 dict(id='telegram', t='Chat with a bot on Telegram', d='A Telegram message reaches OpenClaw through the gateway\u2019s Telegram proxy, and the reply goes back the same way.', steps=[
  ('telegram-app', 'Owner sends a message to the bot account.', 'You send a message to the bot in Telegram.'),
  ('tg-api', 'Telegram holds the update for the bot.', 'Telegram\u2019s servers hold it for the bot.'),
  ('openclaw', 'OpenClaw polls http://gateway:8080/telegram-api/bot<token>/getUpdates instead of api.telegram.org.', 'OpenClaw asks for new messages, but only through the gateway.'),
  ('tg-proxy', 'telegram_proxy.py fetches from api.telegram.org and scans inbound (PII, injection) before returning updates.', 'The gateway fetches the message and checks it for tricks and personal data.'),
  ('llm-proxy', 'OpenClaw calls the model at gateway /v1/... (see "Ask an AI model").', 'OpenClaw thinks about the answer, asking an AI model through the gateway.'),
  ('tg-proxy', 'Outbound sendMessage filtered: credential blocking, XML stripping.', 'The reply is checked so no secrets or junk leak out.'),
  ('telegram-app', 'Telegram delivers the reply.', 'You see the answer in Telegram.')]),
 dict(id='llm', t='Ask an AI model', d='How an agent\u2019s request for an AI answer reaches Claude or a local model, with keys added by the gateway.', steps=[
  ('openclaw', 'Agent posts to http://gateway:8080/v1/messages or /v1/chat/completions.', 'An agent needs an answer from an AI model and asks the gateway, not the provider.'),
  ('llm-proxy', 'main.py /v1/{path} -> LLMProxy.proxy_messages(_streaming); usage logged.', 'The gateway\u2019s AI proxy takes the request and logs it.'),
  ('sec:anthropic_oauth_token', 'Gateway reads /run/secrets/anthropic_oauth_token. Note: compose also mounts provider keys into OpenClaw and Hermes (conflicts with ADR-004; see GAPS.md).', 'It adds the real sign-in for the AI provider.'),
  ('anthropic', 'Forwarded to https://api.anthropic.com (or OpenAI / Gemini by model ref).', 'The request goes to Claude in the cloud.'),
  ('rapidmlx', 'On quota or OOM errors: _local_failover_base routes to a local backend by model prefix (ollama/, lmstudio/, openai-local/).', 'If the cloud says "quota used up", the gateway switches to a model running on marvin and tells you in Telegram.'),
  ('audit-db', 'Failover events recorded via AuditChain.', 'The switch is written to the audit log.'),
  ('openclaw', 'Response translated back to the format the agent asked for.', 'The agent gets its answer in the format it expects.')]),
 dict(id='edge', t='A hosted agent uses your tools', d='Claude (or another hosted assistant) calls the Inbound MCP Edge; the gateway decides, asks for approval on writes, and runs the tool.', steps=[
  ('hosted-agents', 'Claude connector calls https://<edge funnel host>/mcp.', 'You ask Claude to add a note to your vault.'),
  ('edge-funnel', 'Dedicated Tailscale node; serve.json proxies only /mcp, /.well-known/, /authorize, /token, /register.', 'The request arrives at a separate public doorway that only leads to the edge.'),
  ('mcp-edge', 'edge_app.py terminates MCP; OAuth + JWT check (edge_jwt.py).', 'The edge checks Claude signed in properly.'),
  ('edge-svc', 'GatewayClient POST /rpc with edge_gateway_token -> routes.py -> call_pipeline.py.', 'It passes the call to the gateway, which makes every decision.'),
  ('pipeline', 'Reuses PromptGuard, PII, egress and audit modules on app_state.', 'The gateway runs its usual safety checks.'),
  ('approvals', 'Write tools return an approval ticket first; the caller repeats the call after the owner approves.', 'Because it is a write, you are asked to approve; Claude repeats the request once you do.'),
  ('obsidian', 'facades.py vault_* -> Obsidian Local REST API with obsidian_api_key.', 'The note is written to your Obsidian vault.'),
  ('edge-store', 'Ticket and write budget updated.', 'The edge records the ticket and how many writes are left today.')]),
 dict(id='approval', t='Approve a risky action', d='How an action that needs the owner\u2019s yes (email to a new address, new website, deleting files, installing a skill) is held and released.', steps=[
  ('openclaw', 'Agent attempts email_sending / file_deletion / external_api_calls / skill_installation, or a new egress domain.', 'An agent tries something that needs your permission, such as e-mailing someone new.'),
  ('egress', 'Egress filter or /email/send sees an unknown destination.', 'The gateway notices the destination is not on the allowed list.'),
  ('approvals', 'EnhancedApprovalQueue.submit -> ApprovalQueueItem (MFA guard optional).', 'The action is put on hold in the approval queue.'),
  ('approvals-db', 'ApprovalStore persists the item in agentshroud_approvals.db.', 'It is saved so a restart does not lose it.'),
  ('tg-proxy', 'Owner gets a Telegram message with Approve / Deny inline buttons; /ws/approvals updates the dashboard.', 'You get a Telegram message with Approve and Deny buttons, and the dashboard shows it too.'),
  ('owner', 'Owner taps Approve or Deny (or uses /soc/v1/approvals).', 'You decide.'),
  ('audit-db', 'Decision recorded; action released or refused.', 'The decision is logged and the action goes ahead or is blocked.')]),
 dict(id='sunday', t='Sunday upgrade: dev, then prod', d='Every Sunday everything is upgraded to the newest release, tried on dev first, and promoted to prod only on a dated dev PASS.', steps=[
  ('launchd', 'com.agentshroud.sunday-upgrade.plist fires at 06:00.', 'At 6 a.m. on Sunday, marvin starts the weekly upgrade on its own.'),
  ('sunday-launcher', 'scripts/sunday-upgrade.sh starts a tmux Claude Code session (unattended) with prompts/sunday-upgrade.md.', 'An AI session reads the instructions and works out what can be upgraded.'),
  ('discover', 'discover_upstream_versions.py: latest OpenClaw/Hermes; registry queries for the rest.', 'It looks up the newest releases instead of guessing.'),
  ('sunday-apply', 'sunday-upgrade-apply.sh --env dev: preflight, baseline, scan, apply, verify, soak.', 'A strict script applies the upgrade to the dev copy, scans it and checks it stays healthy.'),
  ('versions-env', 'Pins bumped in docker/versions.env.', 'The new versions are written into the pin file.'),
  ('dev-stack', 'Rebuild + 120 s soak; handoff JSON PASS / SCAN_INCOMPLETE / FAIL.', 'Dev is rebuilt and watched; a pass is written down with today\u2019s date.'),
  ('reports', 'Prod run refuses (exit 15) unless today\u2019s dev handoff says PASS.', 'The upgrade record is checked: prod only goes ahead if dev passed today.'),
  ('prod-stack', 'sunday-upgrade-apply.sh --env prod: rebuild, verify live image labels match the pins (exit 26 otherwise).', 'Prod is upgraded and checked that it really runs the new versions.'),
  ('hermes', 'Report staged into hermes-config; Hermes "Sunday Upgrade Report" cron sends it to Telegram at 08:30.', 'You get a report in Telegram saying what changed from what to what.')]),
 dict(id='cicd', t='From a commit to production', d='How a code change is checked, merged and deployed to marvin.', steps=[
  ('owner', 'Work on a branch or worktree; never commit to main (hook-enforced).', 'A change is made on its own branch.'),
  ('github', 'Open a pull request; branch protection requires review (admin override for solo PRs).', 'A pull request is opened on GitHub.'),
  ('wf-ci', 'CI: pytest (3.11, 3.13; cov >= 84), gitleaks, lint, smoke-static, benchmark, DAST, docs drift.', 'Automated tests, secret scans and lint run.'),
  ('wf-security-scan', 'Trivy, Semgrep, pip-audit, image signing.', 'Security scans run on the code and images.'),
  ('github', 'Merge to main (check CI first: main requires no checks).', 'The change is merged once checks are green.'),
  ('graphify', 'Refresh graphify-out (mandatory before a prod rebuild).', 'The knowledge graph is refreshed.'),
  ('rollback-tags', 'Tag pre-deploy-<UTC> on main HEAD and push it.', 'A rollback point is tagged.'),
  ('asb', 'scripts/asb rebuild (full) builds images and runs compose for project agentshroud.', 'The stack is rebuilt on marvin.'),
  ('prod-stack', 'post-deploy-check.sh / smoke; containers healthy.', 'Health checks confirm production is running the new code.')]),
]
for w in WF:
    w['steps'] = [dict(component=s, what=a, plain=b) for s, a, b in w['steps']]
    for s in w['steps']: assert s['component'] in comps, s['component']

# ---------------- every tracked file belongs to a part ----------------
for k, v in {'gateway/': 'gw-app', 'docker/': 'compose', 'docs/': 'readme', 'skills/': 'bot-skills', '.agents/': 'agent-skills', '.github/': 'wf-ci'}.items(): claims.setdefault(k, v)
def owner_of(f):
    if f in claims and claims[f]: return claims[f]
    best = max((k for k in claims if k.endswith('/') and f.startswith(k) and claims[k]), key=len, default=None)
    return claims[best] if best else None
unowned = [f for f in FILES if not owner_of(f)]
for f in FILES:
    o = owner_of(f)
    if o: comps[o].setdefault('_files', 0); comps[o]['_files'] += 1
for c in comps.values():
    if c.get('_files'): c['attributes']['tracked_files'] = c.pop('_files')
    else: c.pop('_files', None)
for e in edges:
    assert e['from'] in comps and e['to'] in comps, e
inv = dict(snapshot='%s, commit %s' % (datetime.date.today().isoformat(), HEAD), commit=HEAD, commit_date=HEADDATE, repo='agentshroud',
           purpose='AgentShroud is a security proxy that sits between autonomous AI agents (OpenClaw, Hermes, and hosted assistants such as Claude) and everything they touch. Every message, AI request, web call, command and tool call is checked, logged and allowed, held for the owner\u2019s approval, or blocked, without changing how the agents work.',
           components=sorted(comps.values(), key=lambda c: c['id']), connections=edges, workflows=WF, unowned_files=unowned,
           live=dict(docker_ok=DOCKER_OK, containers={k: v[1] for k, v in ps.items()}, funnel_ports=funnel))
json.dump(inv, open(os.path.join(PM, 'inventory.json'), 'w'), indent=1, ensure_ascii=False)
print('inventory: %d components, %d connections, %d workflows, %d tracked files, %d without a part' % (len(comps), len(edges), len(WF), len(FILES), len(unowned)))
if unowned: print('  unowned:', unowned[:15])
