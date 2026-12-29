# AgentShroud widget relay

Lives in `widget_relay/` of the agentshroud repo since SCRUM-856 (moved from the
standalone `agentshroud-widget-relay` repo). Run the commands below from this directory.

Read-only status relay for home-screen widgets. It holds the gateway password on this
Mac and serves a few non-secret fields, so no device holds the owner password. It sends
only a fixed list of GETs to the gateway (see `SOURCES` in `relay.py`), binds 127.0.0.1
only, and follows no redirects. Python standard library only.

It points at the **dev** gateway (9080) and refuses the prod port (8080) unless
`ALLOW_PROD=1`.

## Run the tests

    # from the repo root; CI runs them with the gateway suite
    python -m pytest -q gateway/tests/test_widget_relay.py

## Owner steps

1. Put the **dev** gateway password in place (typed hidden; not saved in shell history):

       umask 077; mkdir -p ~/.config/agentshroud-widget-relay
       read -rs "P?Dev gateway password: " && printf '%s\n' "$P" > ~/.config/agentshroud-widget-relay/gateway_password; unset P

2. Create the relay-only widget token. It is not the gateway password, and the relay
   refuses to serve if the two match:

       openssl rand -hex 32 > ~/.config/agentshroud-widget-relay/widget_token
       chmod 600 ~/.config/agentshroud-widget-relay/*

3. Config, then start it:

       cp relay.env.example relay.env
       /opt/homebrew/bin/python3.14 relay.py

4. Check it from another terminal:

       curl -s http://127.0.0.1:9091/healthz
       curl -s -H "Authorization: Bearer $(cat ~/.config/agentshroud-widget-relay/widget_token)" http://127.0.0.1:9091/summary

5. Run at login (nothing here is loaded for you):

       cp launchd/com.agentshroud.widget-relay.plist ~/Library/LaunchAgents/
       launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.agentshroud.widget-relay.plist
       # undo: launchctl bootout gui/$(id -u)/com.agentshroud.widget-relay

6. Expose on the tailnet only (TLS; not Funnel, so not on the public internet):

       tailscale serve --bg --https=9091 http://127.0.0.1:9091
       # undo: tailscale serve --https=9091 off

## Widget setup

URL: `https://marvin.tail240ea8.ts.net:9091/summary`, header `Authorization: Bearer <widget token>`.
If the widget app cannot set headers, use `...:9091/summary?token=<widget token>`. The relay
never logs request lines, but a token in a URL can be kept by the app or synced; prefer the header.

| Show | JSON path |
|---|---|
| Overall: ok / warn / down | `overall` (why: `reasons[0]`) |
| Gateway up / version | `gateway.up`, `gateway.version` |
| Containers | `containers.healthy`, `containers.total` |
| Agent 1 name / status | `agents[0].name`, `agents[0].status` |
| Vendors | `vendors.active`, `vendors.killed`, `vendors.lockdown`, `vendors.calls`, `vendors.denials` |
| Pending | `pending.approvals`, `pending.egress` |
| Updates | `updates_available` |
| Risk | `risk.score`, `risk.level` |
| Time | `updated_at` |

A field that could not be read is `null`. Data is cached for 60 s (`updates` for an hour,
because each call makes the gateway ask GitHub). Vendor counters reset when the gateway restarts.

`overall` is `down` if the gateway's /status fails; `warn` for a bad container, agent
down, killed or locked vendor, anything pending, risk above low, or a source that could
not be read (unknown is not OK; updates and soc_health are exempt); otherwise `ok`.

## Dev containers may be invisible from this account

Dev runs in the agentshroud-bot account's own Colima VM. This account's Docker listed only
the prod containers, so on dev `containers` will probably be `null` with reason
"no containers found with that prefix", and `overall` will be `warn`. To see dev containers,
set `DOCKER_HOST` in relay.env to a socket this account may read, for example
`unix:///Users/agentshroud-bot/.colima/default/docker.sock` (untested; do not loosen
permissions just for this). On prod this account's default Docker works.

## Switching to prod later (only when you decide to)

In relay.env set `GATEWAY_URL=http://127.0.0.1:8080`, `ALLOW_PROD=1`,
`CONTAINER_PREFIX=agentshroud-`, replace the password file with the prod password, then
restart the relay. The prod password acts as owner; keep the file chmod 600.
