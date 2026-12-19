#!/usr/bin/env bash
# free signals: https://194-242-56-10.sslip.io/m/gh
set -euo pipefail
# Run after configuring the WASM build (provides the pinned JSON header).
repo=$(cd "$(dirname "$0")/../.." && pwd)
build=${1:-"$repo/build-threaded"}
mkdir -p "$build/replay-candle-clock-test"
em++ -std=c++20 -O1 -include span -I"$repo/src" -I"$build/include" \
    "$repo/tests/wasm/replay_candle_clock_test.cpp" "$repo/src/core/candle_manager.cpp" \
    "$repo/src/stream_handler.cpp" "$repo/src/types/types.cpp" \
    -sENVIRONMENT=node -o "$build/replay-candle-clock-test/replay_candle_clock.js"
node "$build/replay-candle-clock-test/replay_candle_clock.js"
