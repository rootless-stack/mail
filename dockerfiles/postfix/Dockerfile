FROM docker.io/library/alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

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
