#!/bin/sh
# Inside any image: <user> <uid> <gid> [<group>:<gid> ...].
# The host mounts (queue, run dirs, uv cache) and the quadlet's
# UserNS=keep-id:uid=,gid= are tied to numeric ids, but Alpine assigns system
# ids in package order, so a changed package set silently moves them.  The
# Dockerfiles create these users before any `apk add`; this keeps them honest.
set -eu
user=$1 uid=$2 gid=$3
shift 3
fail() { echo "ids: $1" >&2; exit 1; }
[ "$(id -u "$user")" = "$uid" ] || fail "$user has uid $(id -u "$user"), want $uid"
[ "$(id -g "$user")" = "$gid" ] || fail "$user has gid $(id -g "$user"), want $gid"
for g in "$@"; do
    [ "$(getent group "${g%%:*}" | cut -d: -f3)" = "${g#*:}" ] \
        || fail "group ${g%%:*} is not gid ${g#*:}"
done
echo "ids: $user $uid:$gid ok"
