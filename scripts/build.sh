#!/bin/bash
set -e

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd -- "$(dirname -- "$SCRIPT_DIR")"

cmake -S . -B build -G Ninja
cmake --build build --parallel 2

./build/FlowForge.exe