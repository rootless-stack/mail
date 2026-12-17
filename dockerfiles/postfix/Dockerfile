FROM docker.io/library/alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

# Fix the ids the host-mounted spool and IPC ACLs use (postfix 1000:1000,
# postdrop 1001, outside Alpine's <1000 system range) before any package
# can claim or shift them.
RUN addgroup -g 1000 postfix && \
    addgroup -g 1001 postdrop && \
    adduser -u 1000 -G postfix -H -D -h /var/spool/postfix -s /sbin/nologin postfix

RUN apk upgrade --no-cache && \
    apk add --no-cache \
    postfix \
    postfix-ldap \
    postfix-pcre \
    postfix-pgsql \
    ca-certificates \
    tzdata && \
    # Create postfix spool directories
    { postfix set-permissions || true; }

EXPOSE 25 465 587

COPY --chmod=0755 entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
