#!/usr/bin/env bash
set -euo pipefail

ROM_DIR="${ROM_DIR:-$HOME/arrow13_ext}"
cd "$ROM_DIR"

export USE_CCACHE="${USE_CCACHE:-1}"
export CCACHE_EXEC="${CCACHE_EXEC:-/usr/bin/ccache}"

set +u
source build/envsetup.sh
lunch arrow_wayne-user
set -u

m -j"$(nproc)" bacon
