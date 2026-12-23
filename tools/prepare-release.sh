#!/usr/bin/env bash
set -euo pipefail

rust_version=$(cat "$GOLDEN_AUTHOR/tools/bootstrap/rust-version")
rustup target add wasm32-unknown-unknown --toolchain "$rust_version"
cargo +"$rust_version" build --manifest-path decoder/Cargo.toml --target-dir decoder/target \
    --locked --release --target wasm32-unknown-unknown
cp decoder/target/wasm32-unknown-unknown/release/cloud_decoder.wasm cloud.wasm
node schema.ts
node tests/schema.mjs
