#!/usr/bin/env bash
# Build from the lockfile without embedding checkout or Cargo-cache paths.
set -euo pipefail
cd "$(dirname "$0")/.."
root=$(pwd -P)
cargo_home=$(cd "${CARGO_HOME:-$HOME/.cargo}" && pwd -P)
target=${CARGO_TARGET_DIR:-$root/target}
mkdir -p "$target"
export CARGO_TARGET_DIR=$(cd "$target" && pwd -P)
# The encoded form preserves paths containing spaces as single arguments.
printf -v CARGO_ENCODED_RUSTFLAGS '%s\x1f%s\x1f%s' \
  "--remap-path-prefix=$root=/plugin" \
  "--remap-path-prefix=$cargo_home=/cargo" \
  "--remap-path-prefix=$CARGO_TARGET_DIR=/build"
export CARGO_ENCODED_RUSTFLAGS
cargo build --locked --release --target wasm32-wasip2
mkdir -p dist
cp "$CARGO_TARGET_DIR/wasm32-wasip2/release/openidea_plugin_markdown_formatter.wasm" dist/plugin.wasm
openidea-plugin check .
