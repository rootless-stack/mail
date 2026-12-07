FROM docker.io/library/alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

# postfwd: the daily outbound cap in front of postfix's submission and
# Sieve listeners (config/postfwd/postfwd.cf).  Alpine's
# package, run as its `postfwd` user (100:101, Pattern A).
RUN apk upgrade --no-cache && apk add --no-cache postfwd tzdata
COPY postfwd-health /usr/local/bin/postfwd-health

USER postfwd
# No DNS (every rule is local), policy socket in the mail IPC dir, and the
# rate counters saved on shutdown and loaded at start (--save_rates) and
# kept across a SIGHUP rule reload (--keep_rates).
ENTRYPOINT ["postfwd3", "--nodaemon", "--stdout", "--nodns", \
    "--user", "postfwd", "--group", "postfwd", \
    "--proto", "unix", "--port", "/run/rootless-ipc/mail/postfwd.sock", "--server_umask", "0111", \
    "--save_rates", "/var/lib/postfwd/rates", "--keep_rates", \
    "--file", "/etc/postfwd/postfwd.cf"]
