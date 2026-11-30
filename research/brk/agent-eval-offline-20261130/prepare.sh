#!/usr/bin/env bash
# Network is permitted only for public source/dependency preparation, never inference.
set -euo pipefail
if [ "$#" -ne 1 ]; then echo 'Usage: bash prepare.sh ENVIRONMENT_DIRECTORY' >&2; exit 2; fi
here=$(cd -- "$(dirname -- "$0")" && pwd)
mkdir -p "$1"
root=$(realpath "$1")
if [ ! -d "$root/tau2/.git" ]; then
  git init "$root/tau2"
  git -C "$root/tau2" remote add origin https://github.com/sierra-research/tau2-bench.git
  git -C "$root/tau2" config core.autocrlf false
  git -C "$root/tau2" sparse-checkout init --no-cone
  git -C "$root/tau2" sparse-checkout set '/*' '!/data/tau2/results/' '!/src/experiments/' '!/web/' '!/docs/'
fi
GIT_TERMINAL_PROMPT=0 git -C "$root/tau2" -c http.version=HTTP/1.1 fetch --depth 1 --filter=blob:none origin 989d3285ae669e49503324bdb9981bf14fccedeb
git -C "$root/tau2" checkout --detach 989d3285ae669e49503324bdb9981bf14fccedeb
python3 -m venv "$root/bootstrap"
"$root/bootstrap/bin/pip" install --disable-pip-version-check uv==0.9.10
cd "$root/tau2"
UV_PYTHON_DOWNLOADS=never "$root/bootstrap/bin/uv" sync --python /usr/bin/python3 --frozen --extra dev
docker build -t brk-offline-audit:20261130 -f "$here/Dockerfile.audit" "$here"
echo "Prepared: $root/tau2; run reproduce.sh with a fresh output directory"
