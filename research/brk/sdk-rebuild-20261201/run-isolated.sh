#!/usr/bin/env bash
set -euo pipefail
root=${BRK_REBUILD_ROOT:-/local/brk/experiments/sdk-rebuild-20261201-a}
case "$root" in /local/brk/experiments/sdk-rebuild-*) ;; *) exit 2;; esac
attempt=${BRK_REBUILD_ATTEMPT:-d}
case "$attempt" in *[!a-z0-9]*|'') exit 2;; esac
sudo -n unshare --mount --propagation private bash -s -- "$root" "$attempt" <<'INNER'
set -euo pipefail
root=$1
attempt=$2
control=$root/control-$attempt
test -f "$root/sdk/.brk-rebuild-marker.json"
for path in /local/brk/data /local/brk/src /local/brk/venv; do
  mount -t tmpfs -o ro,mode=000 brk-rebuild-mask "$path"
done
mount --bind "$root/sdk" /local/brk/sdk
mount -o remount,bind,ro /local/brk/sdk
test ! -e "$control"
install -d -o lvtao -g NYU-NetSec -m 700 "$control" "$root/docker-data-$attempt" "$root/docker-exec-$attempt"
cat > "$control/containerd.toml" <<TOML
version = 3
root = "$root/containerd-data-$attempt"
state = "$root/containerd-state-$attempt"
imports = []
disabled_plugins = ["io.containerd.cri.v1.images", "io.containerd.cri.v1.runtime", "io.containerd.grpc.v1.cri"]
[grpc]
address = "$control/containerd.sock"
TOML
containerd --config "$control/containerd.toml" --log-level error > "$control/containerd.log" 2>&1 &
containerd_pid=$!
daemon_pid=
cleanup() {
  if [ -n "$daemon_pid" ] && kill -0 "$daemon_pid" 2>/dev/null; then kill -TERM "$daemon_pid"; fi
  if [ -n "$daemon_pid" ]; then wait "$daemon_pid" || true; fi
  if kill -0 "$containerd_pid" 2>/dev/null; then kill -TERM "$containerd_pid"; fi
  wait "$containerd_pid" || true
  printf 'private daemons stopped\n' > "$control/daemon-stopped.txt"
}
trap cleanup EXIT
for n in $(seq 1 30); do
  if ctr --address "$control/containerd.sock" version > "$control/containerd-version.txt" 2>&1; then break; fi
  kill -0 "$containerd_pid"
  sleep 1
done
ctr --address "$control/containerd.sock" version > "$control/containerd-version.txt"
printf '{"features":{"containerd-snapshotter":true}}\n' > "$control/daemon.json"
chmod 600 "$control/daemon.json"
/usr/bin/dockerd --config-file "$control/daemon.json" \
  --host "unix://$control/docker.sock" --data-root "$root/docker-data-$attempt" \
  --exec-root "$root/docker-exec-$attempt" --pidfile "$control/docker.pid" \
  --containerd "$control/containerd.sock" \
  --bridge none --iptables=false --ip6tables=false --ip-forward=false --ip-masq=false \
  --group docker --userland-proxy=false --log-level error \
  > "$control/dockerd.log" 2>&1 &
daemon_pid=$!
export DOCKER_HOST="unix://$control/docker.sock"
ready=false
for n in $(seq 1 45); do
  if docker info > "$control/docker-info.txt" 2>&1; then ready=true; break; fi
  kill -0 "$daemon_pid"
  sleep 1
done
test "$ready" = true
docker image ls --no-trunc --format '{{.ID}}' > "$control/initial-images.txt"
test ! -s "$control/initial-images.txt"
/usr/bin/python3 - "$root" <<'PY'
import hashlib,json,sys
from pathlib import Path
r=Path(sys.argv[1]);f=json.loads((r/'sdk-freeze.json').read_text())
p=Path('/proj/NYU-NetSec/lvtao-brk/20261129/deployment/runner-image.tar.zst')
assert hashlib.sha256(p.read_bytes()).hexdigest()==f['container_image_archive_sha256']
PY
zstd -dc /proj/NYU-NetSec/lvtao-brk/20261129/deployment/runner-image.tar.zst | docker load > "$control/image-load.log"
image=$(cat "$root/src/brk_arch_m5_20261128/container-image.txt")
test "$(docker image inspect --format '{{.Id}}' "$image")" = "$image"
docker image ls --no-trunc --format '{{.ID}}' > "$control/loaded-images.txt"
runuser -u lvtao -- env -u PYTHONPATH -u PYTHONHOME -u LEAN_PATH -u LEAN_SYSROOT \
  BRK_DATA="$root/data" HOME="$root/home" DOCKER_HOST="$DOCKER_HOST" \
  "$root/venv/bin/python" "$root/run_rebuild.py" --root "$root"
INNER
