set -euo pipefail
root=${BRK_RECOVERY_ROOT:-/local/brk/experiments/recovery-20261201-a}
# Mounts are private to this child process; production daemons retain their namespace.
sudo -n unshare --mount --propagation private bash -s -- "$root" <<'INNER'
set -euo pipefail
root=$1
mount -t tmpfs -o ro,mode=000 brk-recovery-production-mask /local/brk/data
mount -t tmpfs -o ro,mode=000 brk-recovery-source-mask /local/brk/src
exec runuser -u lvtao -- env -u PYTHONPATH -u LEAN_PATH BRK_DATA="$root/data" \
  /local/brk/venv/bin/python "$root/run_recheck.py" --root "$root"
INNER
