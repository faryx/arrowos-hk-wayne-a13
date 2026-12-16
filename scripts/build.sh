#!/usr/bin/env bash
set -euo pipefail

ROM_DIR="${ROM_DIR:-$HOME/arrow13_ext}"
cd "$ROM_DIR"

set +u
source build/envsetup.sh
lunch arrow_wayne-user
set -u

export BUILD_NUMBER="${BUILD_NUMBER:-$(date +%Y%m%d)}"

if [ "${USE_RBE:-0}" = "1" ]; then
    unset CCACHE_EXEC || true
    export CCACHE_DISABLE=1
    export NINJA_REMOTE_NUM_JOBS="${NINJA_REMOTE_NUM_JOBS:-16}"
    export RBE_SIGNAPK="${RBE_SIGNAPK:-false}"
    m bacon
else
    export USE_CCACHE="${USE_CCACHE:-1}"
    export CCACHE_EXEC="${CCACHE_EXEC:-/usr/bin/ccache}"
    m -j"$(nproc)" bacon
fi
