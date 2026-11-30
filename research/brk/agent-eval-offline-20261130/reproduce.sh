#!/usr/bin/env bash
set -euo pipefail
if [ "$#" -ne 2 ]; then
  echo 'Usage: bash reproduce.sh PINNED_TAU2_CHECKOUT FRESH_OUTPUT_DIRECTORY' >&2
  exit 2
fi
source=$(realpath "$1")
mkdir -p "$2"
out=$(realpath "$2")
here=$(cd -- "$(dirname -- "$0")" && pwd)
if [ "$out" = "$source" ] || [ "$out" = "$here" ] || [ -n "$(find "$out" -mindepth 1 -maxdepth 1 -print -quit)" ]; then
  echo 'A fresh output directory separate from source and harness is required' >&2
  exit 2
fi
image=${BRK_AUDIT_IMAGE:-brk-offline-audit:20261130}
image=$(docker image inspect "$image" --format '{{.Id}}')
docker image inspect "$image" --format '{{json .}}' > "$out.environment.json"
timeout --signal=TERM --kill-after=30 1200 docker run --rm --init \
  --network none --cap-drop ALL --security-opt no-new-privileges --read-only \
  --workdir "$source" \
  --user "$(id -u):$(id -g)" --cpus 2 --memory 8g --pids-limit 256 \
  --mount "type=bind,src=$source,dst=$source,readonly" \
  --mount "type=bind,src=$here,dst=$here,readonly" \
  --mount "type=bind,src=$out,dst=$out" --tmpfs /tmp:rw,size=512m,mode=1777 \
  -e "TAU2_DATA_DIR=$source/data" -e HOME=/tmp -e GIT_OPTIONAL_LOCKS=0 \
  -e PYTHONDONTWRITEBYTECODE=1 -e PYTHONUNBUFFERED=1 -e LITELLM_LOCAL_MODEL_COST_MAP=True \
  -e OMP_NUM_THREADS=1 -e OPENBLAS_NUM_THREADS=1 \
  "$image" "$source/.venv/bin/python" "$here/run_audit.py" --source "$source" --output "$out" \
  > >(tee "$out.stdout.log") 2> >(tee "$out.stderr.log" >&2)
