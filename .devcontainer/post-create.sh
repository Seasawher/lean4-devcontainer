#!/usr/bin/env bash
set -euo pipefail

ccache_dir="${CCACHE_DIR:-$HOME/.ccache}"
ccache_tmp="${CCACHE_TEMPDIR:-/tmp/ccache}"

mkdir -p "$ccache_dir" "$ccache_tmp"
if [ -w "$ccache_dir" ]; then
  true
elif command -v sudo >/dev/null 2>&1; then
  sudo chown -R "$(id -u):$(id -g)" "$ccache_dir"
else
  echo "warning: $ccache_dir is not writable; ccache may fail" >&2
fi

git config --global --add safe.directory "$PWD" || true

if [ ! -f build/release/Makefile ]; then
  cmake --preset dev-release
fi

bash .devcontainer/setup-elan.sh --quiet || true

cat <<'MSG'
Lean development container is ready.

Build Lean with:
  make -C build/release -j$(nproc)

After the first successful build, run this once if `lean --version` does not work:
  bash .devcontainer/setup-elan.sh
MSG
