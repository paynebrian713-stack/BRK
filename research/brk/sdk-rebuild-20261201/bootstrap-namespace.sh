set -euo pipefail
root=${BRK_REBUILD_ROOT:-/local/brk/experiments/sdk-rebuild-20261201-a}
backup=${BRK_BACKUP_ROOT:-/proj/NYU-NetSec/lvtao-brk/20261129}
sudo -n unshare --mount --propagation private bash -s -- "$root" "$backup" <<'INNER'
set -euo pipefail
root=$1
backup=$2
for path in /local/brk/data /local/brk/src /local/brk/sdk /local/brk/venv; do
  mount -t tmpfs -o ro,mode=000 brk-rebuild-mask "$path"
done
exec runuser -u lvtao -- env -u PYTHONPATH -u LEAN_PATH \
  /usr/bin/ionice -c2 -n7 /usr/bin/nice -n10 /usr/bin/python3 "$root/bootstrap.py" \
  --root "$root" --backup-root "$backup"
INNER
