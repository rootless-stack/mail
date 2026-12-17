FROM docker.io/library/alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

# vmail with a fixed uid/gid to match host volume ownership, created before
# any package can claim the ids.
# dovecot 1002 and dovenull 1003 are outside Alpine's <1000 system range and
# distinct from postfix (1000) so their mapped host subuids stay isolated
# in tmpfiles.d/rootless-ipc-mail.conf.j2.
RUN addgroup -g 5000 vmail && \
    adduser -u 5000 -G vmail -H -D -s /sbin/nologin vmail && \
    addgroup -g 1002 dovecot && \
    addgroup -g 1003 dovenull && \
    adduser -u 1002 -G dovecot -H -D -h /dev/null -s /sbin/nologin dovecot && \
    adduser -u 1003 -G dovenull -H -D -h /dev/null -s /sbin/nologin dovenull && \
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
