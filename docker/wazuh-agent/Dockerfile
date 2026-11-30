# Wazuh HIDS agent — standalone sidecar container.
#
# Split out of gateway/Dockerfile 2026-09-06: wazuh-agentd's compiled-in
# privilege-drop calls setgroups()+setgid()+setuid() to switch from root to
# the "wazuh" system user at startup — a call that unconditionally requires
# CAP_SETGID/CAP_SETUID as *effective* capabilities. The gateway container
# runs non-root from the moment it boots (no root phase ever exists there)
# under cap_drop: ALL, and three separate mechanisms to hand it that
# capability post-hoc all failed: docker-compose cap_add only reaches the
# bounding set for a non-root process, not its effective set; a matching
# primary GID doesn't help because setgroups() has no same-list exception the
# way setgid() does; and a setcap file capability failed outright with
# "unable to set CAP_SETFCAP effective capability" even under --privileged,
# a Colima/VM-level restriction on security.capability xattrs, not a Docker
# flag problem. Running wazuh-agentd from genuine root — its intended
# deployment model — sidesteps all of that: real root has every capability
# it needs, and it renounces them itself once dropped.
#
# SCRUM-101: 4.9.2 → 4.14.7 (latest 4.x; ships underscore >= 1.13, retiring
# the CVE-2021-23358 .trivyignore suppression, and clears accumulated
# agent-lib CVEs).
# 2026-09-26 Sunday upgrade: 4.14.7 → 4.14.8 (latest 4.x per packages.wazuh.com);
# base image digest refreshed too — was 8d9d0b8b..., now 7c61056e...
FROM python:3.13-slim@sha256:70729b46c69b4f1e97c4822c1af3df53a1476cf5ddc6c087c0c10bc3a5678c2f

ENV DEBIAN_FRONTEND=noninteractive
ARG WAZUH_VERSION=4.14.11

RUN mkdir -p /apt-dl/partial \
    && sed -i 's/^Signed-By:.*/Trusted: yes/' /etc/apt/sources.list.d/debian.sources \
    && apt-get update \
    && apt-get -o Dir::Cache::archives=/apt-dl install -y --no-install-recommends \
        curl ca-certificates gpg \
    && curl -sSfL --retry 5 --retry-delay 10 --retry-all-errors https://packages.wazuh.com/key/GPG-KEY-WAZUH \
        | gpg --dearmor -o /usr/share/keyrings/wazuh.gpg \
    && echo "deb [trusted=yes signed-by=/usr/share/keyrings/wazuh.gpg] https://packages.wazuh.com/4.x/apt/ stable main" \
        > /etc/apt/sources.list.d/wazuh.list \
    && apt-get update \
    && WAZUH_MANAGER=127.0.0.1 apt-get -o Dir::Cache::archives=/apt-dl install -y --no-install-recommends \
        wazuh-agent=${WAZUH_VERSION}-1 \
    && rm -rf /apt-dl /var/lib/apt/lists/*

# Realign the package-created "wazuh" user/group onto uid/gid 1000 so FIM
# reads land on the same identity that owns the shared host bind mounts and
# named volumes (gateway's "agentshroud" user is also uid 1000) — otherwise
# wazuh-agentd, running as its own dropped "wazuh" user, can't read files
# the gateway container wrote.
RUN usermod -u 1000 wazuh && groupmod -g 1000 wazuh \
    && chown -R wazuh:wazuh /var/ossec

# Bake in ossec.conf (FIM on /app/gateway + Falco alert ingestion + security
# scan reports — see docker-compose.yml's wazuh-agent service for the exact
# shared mounts this expects).
COPY docker/wazuh/ossec.conf /var/ossec/etc/ossec.conf
# client.keys deliberately left EMPTY, not pre-registered. A real
# wazuh-manager exists now (2026-09-18) and this agent's ossec.conf has a
# real <enrollment> block pointed at it — wazuh-agentd's own built-in
# auto-enrollment (no separate agent-auth call needed) negotiates a real key
# on first connect. The previous placeholder key
# ("001 agentshroud-gateway any c00...001") only ever existed so the process
# wouldn't crash with no manager to talk to at all; a fake key here now would
# just make the agent think it's already registered and skip enrollment,
# permanently failing against a manager that has no matching entry for it.
RUN touch /var/ossec/etc/client.keys && \
    chmod 640 /var/ossec/etc/client.keys && \
    chown wazuh:wazuh /var/ossec/etc/client.keys

# Strip setuid/setgid bits repo-wide (CIS Docker Benchmark 4.8) — safe here:
# wazuh-agentd's privilege drop is a plain setuid()/setgid() syscall pair
# performed by the process itself while genuinely root, not a setuid-bit
# executable, so this hardening step doesn't interfere with it.
RUN find / -perm /6000 -type f -exec chmod a-s {} + 2>/dev/null || true

# /var/ossec/etc is the persistent wazuh-agent-etc volume, so after an upgrade
# it still holds the OLD release's internal_options.conf. That file is
# vendor-owned (site overrides belong in local_internal_options.conf) and a
# newer wazuh-agentd refuses to start without its new keys: 4.14.9 on a
# 4.14.8 volume -> "CRITICAL: (2301): Definition not found for:
# 'agent.tcp_keepidle'" crash loop (dev, 2026-10-25). Keep a pristine copy
# outside the volume and re-sync just that file on every start; ossec.conf,
# client.keys and local_internal_options.conf in the volume are untouched.
# cp onto the existing file keeps its owner/mode and needs only DAC_OVERRIDE;
# install/chmod would need FOWNER, which cap_drop ALL removes.
RUN cp /var/ossec/etc/internal_options.conf /var/ossec/internal_options.conf.dist

# agentd's own daily log rotation is off (monitord.rotate_log=0). The container
# is read_only and /var/ossec/logs/wazuh is not writable, so the first midnight
# rotation crashed agentd on dev and prod: 2026-10-27 00:00:10 "(1107): Could
# not create directory 'logs/wazuh/2026' ... Read-only file system". There is
# nothing to rotate anyway: ossec.log sits on the read-only root (0 bytes) and
# agentd's log goes to stdout under -f. Applied here at every start, not baked
# in, because local_internal_options.conf lives in the wazuh-agent-etc volume
# that an image rebuild never reaches; any older rotate_log line is dropped
# first so restarts never stack duplicates. /var/ossec/tmp is a tmpfs.
#
# Deliberately no USER directive — wazuh-agentd must start as root so its
# own internal privilege drop (-u wazuh -g wazuh, both now uid/gid 1000) can
# succeed; it renounces root itself within the first seconds of running.
ENTRYPOINT ["/bin/sh", "-c", "cp -f /var/ossec/internal_options.conf.dist /var/ossec/etc/internal_options.conf && chown wazuh:wazuh /var/ossec/etc/internal_options.conf && L=/var/ossec/etc/local_internal_options.conf && { grep -v '^monitord.rotate_log=' \"$L\" 2>/dev/null; echo monitord.rotate_log=0; } > /var/ossec/tmp/lio.conf && cp -f /var/ossec/tmp/lio.conf \"$L\" && chown wazuh:wazuh \"$L\" && exec /var/ossec/bin/wazuh-agentd \"$@\"", "--"]
CMD ["-f"]

# Repo commit this image was built from (set by scripts/asb and
# sunday-upgrade-apply.sh via docker-compose.yml build args). Last so the
# per-commit ARG never invalidates cached layers above it.
ARG AGENTSHROUD_GIT_SHA=unknown
LABEL org.opencontainers.image.revision="${AGENTSHROUD_GIT_SHA}"
