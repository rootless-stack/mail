FROM docker.io/library/alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

# Fix the uid/gid (100:101) before any package can claim them: Alpine hands
# out system ids sequentially, so package-set changes shift them otherwise.
RUN addgroup -S -g 101 rspamd && \
    adduser -S -u 100 -G rspamd -H -h /var/lib/rspamd -s /sbin/nologin rspamd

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
