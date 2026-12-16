#!/bin/bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# colima-firewall.sh — Apply network security rules inside Colima VM.
#
# Addresses: C1, C2, H4 from the container security audit (2026-03-05).
# See docs/security/container-security-audit-v0.8.0.md for full details.
#
# Run after Colima starts or on a cron schedule for self-healing.
# Usage: ./docker/scripts/colima-firewall.sh
#
# What this does:
#   1. Blocks bot container from reaching host SSH (C1/C2)
#   2. Blocks bot from direct pihole access (H4) — must go through gateway
#   3. Fixes Colima VM routing if internet access is lost (known vz driver issue)

set -euo pipefail

echo "[firewall] Applying AgentShroud network security rules..."

# ── Fix Colima VM internet routing ───────────────────────────────────────────
# The VM has two ways out: eth0 (192.168.5.2) and col0 (192.168.64.1, vmnet).
# Either can die while the other works: eth0 has lost NAT, and on 2026-12-10 col0
# was dead on both marvin VMs. So a route is only ever switched to an interface
# that has just been shown to reach the internet. This used to delete the eth0
# route and add a col0 one after a single failed request, without checking col0,
# which can cut a working VM off.
#
# Requests go to IP addresses so that a DNS fault is never treated as a routing
# fault. The existing DHCP routes are kept as a fallback.
colima ssh -- bash -c '
  online() {
    # $@ = extra curl arguments, e.g. --interface col0
    local ip
    for ip in 1.1.1.1 140.82.112.3; do
      curl -sk "$@" --connect-timeout 3 -m 6 -o /dev/null "https://$ip" 2>/dev/null && return 0
    done
    return 1
  }

  iface_works() {
    # $1 = interface, $2 = its gateway. Binding to an interface needs a default
    # route on it, so lend it a last-resort one (metric 4000) if it has none.
    local lent="" rc=0
    if [ -z "$(ip route show default dev "$1" 2>/dev/null)" ]; then
      sudo ip route add default via "$2" dev "$1" metric 4000 2>/dev/null || return 1
      lent=1
    fi
    online --interface "$1" || rc=1
    [ -n "$lent" ] && sudo ip route del default via "$2" dev "$1" metric 4000 2>/dev/null
    return "$rc"
  }

  for attempt in 1 2 3; do
    if online; then
      echo "[firewall] Internet OK"
      exit 0
    fi
    sleep 2
  done

  echo "[firewall] Internet unreachable after 3 attempts — looking for a working route..."
  for candidate in "eth0 192.168.5.2" "col0 192.168.64.1"; do
    read -r dev gw <<< "$candidate"
    iface_works "$dev" "$gw" || continue
    # No metric, so it wins over the DHCP routes and replaces any earlier override.
    sudo ip route replace default via "$gw" dev "$dev"
    if online; then
      echo "[firewall] Route fixed: default is now $dev via $gw"
    else
      echo "[firewall] WARNING: $dev reaches the internet, but the VM still does not after switching to it"
    fi
    exit 0
  done
  echo "[firewall] WARNING: no working route on eth0 or col0 — routes left unchanged"
'

# ── Apply iptables rules (idempotent) ────────────────────────────────────────
# DOCKER-USER chain runs before Docker's own rules.
# Bot container IP: 172.21.0.3 (agentshroud-isolated network)
# Pihole IP: 172.21.0.10
# Host gateway: 192.168.5.0/24

colima ssh -- bash -c '
  # Flush our rules (avoid duplicates on re-run)
  sudo iptables -F DOCKER-USER 2>/dev/null || true

  # ── C1/C2: Block bot network from reaching host SSH ──
  sudo iptables -A DOCKER-USER -s 172.21.0.0/16 -d 192.168.5.0/24 -p tcp --dport 22 -j DROP
  sudo iptables -A DOCKER-USER -s 172.21.0.0/16 -d 172.21.0.1 -p tcp --dport 22 -j DROP

  # ── H4: Block bot from direct pihole access (must go through gateway) ──
  sudo iptables -A DOCKER-USER -s 172.21.0.3 -d 172.21.0.10 -p tcp --dport 80 -j DROP
  sudo iptables -A DOCKER-USER -s 172.21.0.3 -d 172.21.0.10 -p tcp --dport 53 -j DROP
  sudo iptables -A DOCKER-USER -s 172.21.0.3 -d 172.21.0.10 -p udp --dport 53 -j DROP

  # ── RETURN: allow everything else (Docker handles the rest) ──
  sudo iptables -A DOCKER-USER -j RETURN

  echo "[firewall] DOCKER-USER rules applied:"
  sudo iptables -L DOCKER-USER -n --line-numbers
'

echo "[firewall] ✅ All network security rules active"
