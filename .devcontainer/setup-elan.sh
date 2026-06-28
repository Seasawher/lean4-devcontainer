#!/usr/bin/env bash
set -euo pipefail

quiet=0
if [ "${1:-}" = "--quiet" ]; then
  quiet=1
fi

run() {
  if [ "$quiet" -eq 1 ]; then
    "$@" >/dev/null 2>&1
  else
    "$@"
  fi
}

root="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
stage1="$root/build/release/stage1"
stage0="$root/build/release/stage0"

if [ ! -x "$stage1/bin/lean" ] || [ ! -x "$stage0/bin/lean" ]; then
  if [ "$quiet" -eq 0 ]; then
    echo "Lean has not been built yet. Run:"
    echo "  make -C build/release -j\$(nproc)"
  fi
  exit 0
fi

run elan toolchain link lean4 "$stage1"
run elan toolchain link lean4-stage0 "$stage0"

(cd "$root" && run elan override set lean4)
(cd "$root/script" && run elan override set lean4)
(cd "$root/tests" && run elan override set lean4)
(cd "$root/src" && run elan override set lean4-stage0)

if [ "$quiet" -eq 0 ]; then
  echo "Configured elan overrides:"
  echo "  $root -> lean4"
  echo "  $root/src -> lean4-stage0"
  lean --version
fi
