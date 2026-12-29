#!/usr/bin/env bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# SCRUM-846: the Hermes image runs as the non-root "hermes" user (UID 10000)
# from the first process, and both ways of starting it (compose and
# run-standalone.sh) drop every capability and set no-new-privileges.
#
# Static checks only: no docker, no network. They stop a regression back to a
# root container; they do not prove the container boots (that needs a real
# start, see SCRUM-846).
set -uo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
DF="$REPO_ROOT/docker/bots/hermes/Dockerfile"
S6="$REPO_ROOT/docker/bots/hermes/s6"
COMPOSE="$REPO_ROOT/docker/docker-compose.yml"
STANDALONE="$REPO_ROOT/docker/bots/hermes/run-standalone.sh"

PASS=0; FAIL=0
ok()  { echo "  PASS: $*"; PASS=$((PASS + 1)); }
bad() { echo "  FAIL: $*"; FAIL=$((FAIL + 1)); }

echo "== Dockerfile"
last_user="$(grep -E '^USER[[:space:]]' "$DF" | tail -1 | awk '{print $2}')"
case "$last_user" in
  hermes|10000|10000:10000|hermes:hermes) ok "last USER is $last_user" ;;
  *) bad "last USER is '${last_user:-<none>}', want hermes (UID 10000)" ;;
esac
# s6-overlay as non-root needs /run writable by that user.
if grep -Eq 'chown[^&;]*(hermes|10000)[^&;]*[[:space:]]/run([[:space:]]|$)' "$DF"; then
  ok "/run handed to hermes"
else
  bad "no chown of /run to hermes (s6-overlay non-root needs it)"
fi

echo "== s6 services"
n=0
for f in "$S6"/*/run; do
  n=$((n + 1))
  if grep -Eq 's6-setuidgid[[:space:]]+root' "$f"; then
    bad "$(basename "$(dirname "$f")")/run switches to root"
  else
    ok "$(basename "$(dirname "$f")")/run does not switch to root"
  fi
done
[ "$n" -gt 0 ] || bad "no s6 run files found under $S6"

echo "== compose hermes service"
svc="$(awk '/^  hermes:/{f=1;print;next} f&&/^  [a-z][a-z0-9_-]*:[[:space:]]*$/{exit} f' "$COMPOSE")"
[ -n "$svc" ] || bad "hermes service not found in compose"
if printf '%s\n' "$svc" | grep -Eq '^[[:space:]]+cap_drop:' \
   && printf '%s\n' "$svc" | grep -A2 -E '^[[:space:]]+cap_drop:' | grep -Eq -- '-[[:space:]]+ALL'; then
  ok "compose cap_drop: ALL"
else
  bad "compose hermes lacks cap_drop: ALL"
fi
if printf '%s\n' "$svc" | grep -Eq -- '-[[:space:]]+no-new-privileges:true'; then
  ok "compose no-new-privileges:true"
else
  bad "compose hermes lacks no-new-privileges:true"
fi
if printf '%s\n' "$svc" | grep -Eq '^[[:space:]]+cap_add:'; then
  bad "compose hermes adds capabilities back"
else
  ok "compose adds no capabilities"
fi
if printf '%s\n' "$svc" | grep -Eq '^[[:space:]]+user:[[:space:]]*"?(root|0)'; then
  bad "compose overrides the image user to root"
else
  ok "compose does not override the user to root"
fi

echo "== run-standalone.sh"
if grep -Eq -- '--cap-drop[ =]"?ALL' "$STANDALONE"; then
  ok "standalone --cap-drop ALL"
else
  bad "run-standalone.sh lacks --cap-drop ALL"
fi
if grep -Eq -- '--security-opt[ =]"?no-new-privileges(:true)?' "$STANDALONE"; then
  ok "standalone no-new-privileges"
else
  bad "run-standalone.sh lacks --security-opt no-new-privileges"
fi
if grep -Eq -- '--cap-add|(--user|-u)[ =]"?(root|0)([ ":]|$)' "$STANDALONE"; then
  bad "run-standalone.sh adds capabilities or runs as root"
else
  ok "standalone adds no capabilities and no root user"
fi

echo "== secrets injector (non-root: an unreadable secret is never injected empty)"
INJ="$REPO_ROOT/docker/bots/hermes/agentshroud-secrets.sh"
T="$(mktemp -d)"; trap 'chmod -R u+rw "$T" 2>/dev/null; rm -rf "$T"' EXIT
mkdir -p "$T/env"
awk '/^inject\(\) \{/{f=1} f{print} f&&/^\}/{exit}' "$INJ" > "$T/inject.sh"
if [ "$(id -u)" = 0 ]; then
  echo "  (skipped: running as root, unreadable files cannot be simulated)"
elif ! grep -q '^inject() {' "$T/inject.sh"; then
  bad "could not extract inject() from agentshroud-secrets.sh"
else
  printf 'v4lue\n' > "$T/ok.txt"
  printf 'hidden' > "$T/locked.txt"; chmod 000 "$T/locked.txt"
  out="$(S6_ENV="$T/env" sh -c '. "$1"; inject GOOD "$2"; inject LOCKED "$3"' sh \
         "$T/inject.sh" "$T/ok.txt" "$T/locked.txt" 2>&1)"
  if [ "$(cat "$T/env/GOOD" 2>/dev/null)" = "v4lue" ]; then
    ok "readable secret injected without trailing newline"
  else
    bad "readable secret not injected correctly"
  fi
  if [ -e "$T/env/LOCKED" ]; then
    bad "unreadable secret produced an env file (would be empty)"
  else
    ok "unreadable secret leaves the variable unset"
  fi
  if printf '%s' "$out" | grep -q 'ERROR: LOCKED'; then
    ok "unreadable secret logs an ERROR line"
  else
    bad "unreadable secret is not reported"
  fi
  if printf '%s' "$out" | grep -q 'hidden'; then
    bad "injector printed a secret value"
  else
    ok "no secret value in the injector output"
  fi
fi

echo
echo "== $PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ]
