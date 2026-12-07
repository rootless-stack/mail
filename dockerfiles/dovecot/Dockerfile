FROM docker.io/library/alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

RUN apk upgrade --no-cache && \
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
    # vmail with a fixed uid/gid to match host volume ownership
    addgroup -g 5000 vmail && \
    adduser -u 5000 -G vmail -H -D -s /sbin/nologin vmail && \
    mkdir -p /var/mail/vmail /run/dovecot && \
    chown vmail:vmail /var/mail/vmail && \
    chmod 750 /var/mail/vmail

EXPOSE 993 4190

ENTRYPOINT ["dovecot", "-F"]
