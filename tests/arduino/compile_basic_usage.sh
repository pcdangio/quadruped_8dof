#!/bin/sh
set -eu

# Run from the repository root so relative paths work from any directory.
cd "$(dirname "$0")/../.."

# Keep build artifacts in a temporary directory and clean up even on failure.
build_dir=$(mktemp -d)
trap 'rm -rf "$build_dir"' EXIT

# Compile BasicUsage for NodeMCU 1.0 using this checkout.
arduino-cli compile --fqbn esp8266:esp8266:nodemcuv2 \
    --library . --build-path "$build_dir" examples/BasicUsage

# Fail if Arduino selected a different installation of the library.
grep -Fq "\"$PWD/src\"" "$build_dir/libraries.cache" || {
    echo "Expected the library from $PWD/src" >&2
    exit 1
}
