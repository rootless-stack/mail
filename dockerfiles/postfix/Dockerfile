FROM docker.io/library/alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

# Fix the ids the host-mounted spool is owned by (postfix 100:101, postdrop
# 102) before any package can claim them: Alpine hands out system ids
# sequentially, so a changed package set would otherwise shift them and
# postsuper (which drops to the postfix uid) could no longer read the queue.
RUN addgroup -S -g 101 postfix && \
    addgroup -S -g 102 postdrop && \
    adduser -S -u 100 -G postfix -H -h /var/spool/postfix -s /sbin/nologin postfix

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
