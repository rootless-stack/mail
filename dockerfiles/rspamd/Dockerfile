FROM docker.io/library/alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

# Fix the uid/gid (1000:1000, outside Alpine's <1000 system range) before any
# package can claim or shift them.
RUN addgroup -g 1000 rspamd && \
    adduser -u 1000 -G rspamd -H -D -h /var/lib/rspamd -s /sbin/nologin rspamd

RUN apk upgrade --no-cache && \
    apk add --no-cache \
    rspamd \
    rspamd-client \
    rspamd-fuzzy \
    curl \
    ca-certificates \
    tzdata && \
    mkdir -p /var/lib/rspamd /run/rspamd && \
    chown -R rspamd:rspamd /var/lib/rspamd /run/rspamd

USER rspamd
CMD ["rspamd", "--no-fork", "-c", "/etc/rspamd/rspamd.conf"]
