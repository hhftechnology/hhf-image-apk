#!/bin/sh
set -eu
image=${1:?usage: smoke.sh IMAGE}
test "$(docker image inspect "$image" --format '{{.Config.User}}')" = "1000:1000"
docker run --rm --read-only --network none --cap-drop ALL --security-opt no-new-privileges "$image" info | grep -Fx apk-tools
if docker run --rm --read-only --network none --cap-drop ALL --security-opt no-new-privileges "$image" add busybox; then echo 'unexpected mutation' >&2; exit 1; fi
echo 'PASS: rootless offline APK database read, mutation refused'
