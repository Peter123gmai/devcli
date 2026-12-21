#!/usr/bin/env bash
set -euo pipefail

# Build devcli from source into <repo>/bin/devcli
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$SCRIPT_DIR"

CXX="${CXX:-g++}"
CXXFLAGS=(-std=c++17 -Wall -Wextra -O2)
OUT_DIR="bin"
OUT="$OUT_DIR/devcli"

if ! command -v "$CXX" >/dev/null 2>&1; then
    echo "ERROR: '$CXX' not found. Install g++ (e.g. sudo dnf install gcc-c++) and try again." >&2
    exit 1
fi

mkdir -p "$OUT_DIR"

echo "Compiling with $CXX..."
"$CXX" "${CXXFLAGS[@]}" -o "$OUT" main.cpp

echo "Build OK: ./$OUT"
