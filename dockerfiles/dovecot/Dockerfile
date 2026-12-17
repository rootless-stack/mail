FROM docker.io/library/alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

# vmail with a fixed uid/gid to match host volume ownership, created before
# any package can claim the ids.
# dovecot 90 and dovenull 91 are the uids tmpfiles.d/rootless-ipc-mail.conf.j2
# grants the socket directories to.
RUN addgroup -g 5000 vmail && \
    adduser -u 5000 -G vmail -H -D -s /sbin/nologin vmail && \
    addgroup -S -g 101 dovecot && \
    addgroup -S -g 102 dovenull && \
    adduser -S -u 90 -G dovecot -H -h /dev/null -s /sbin/nologin dovecot && \
    adduser -S -u 91 -G dovenull -H -h /dev/null -s /sbin/nologin dovenull && \
    apk upgrade --no-cache && \
    apk add --no-cache \
    dovecot \
    dovecot-ldap \
    dovecot-lmtpd \
    dovecot-pgsql \
    dovecot-pigeonhole-plugin \
    dovecot-fts-flatcurve \
    ca-certificates \
    tzdata \
    openssl \
    curl \
    msmtp && \
    mkdir -p /var/mail/vmail /run/dovecot && \
    chown vmail:vmail /var/mail/vmail && \
    chmod 750 /var/mail/vmail

EXPOSE 993 4190

ENTRYPOINT ["dovecot", "-F"]
