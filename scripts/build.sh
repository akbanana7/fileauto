#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd -- "$(dirname -- "$SCRIPT_DIR")" && pwd)"
BUILD_DIR="${BUILD_DIR:-./build}"
BUILD_CONFIG="${BUILD_CONFIG:-Release}"
BUILD_JOBS="${BUILD_JOBS:-2}"

cd "$PROJECT_DIR"

cmake_args=(-S "$PROJECT_DIR" -B "$BUILD_DIR")
if [[ -n "${Qt6_DIR:-}" ]]; then
    cmake_args+=("-DQt6_DIR=$Qt6_DIR")
fi

if ! cmake "${cmake_args[@]}" "$@"; then
    echo "CMake configure failed. Install Qt 6.5+ with the Quick component and make it discoverable via Qt6_DIR or CMAKE_PREFIX_PATH." >&2
    echo "The C++ compiler must also match the Qt kit. Use a fresh BUILD_DIR if changing compilers." >&2
    exit 1
fi

cmake --build "$BUILD_DIR" --config "$BUILD_CONFIG" --parallel "$BUILD_JOBS"

if [[ "${BUILD_ONLY:-0}" == "1" ]]; then
    exit 0
fi

if [[ -z "${Qt6_DIR:-}" && -f "$BUILD_DIR/CMakeCache.txt" ]]; then
    Qt6_DIR="$(sed -n 's/^Qt6_DIR:[^=]*=//p' "$BUILD_DIR/CMakeCache.txt" | tail -n 1)"
fi

QT_BIN_DIR="${QT_BIN_DIR:-}"
if [[ -z "$QT_BIN_DIR" && -n "${Qt6_DIR:-}" ]]; then
    qt6_cmake_dir="$Qt6_DIR"
    if command -v cygpath >/dev/null 2>&1; then
        qt6_cmake_dir="$(cygpath -u "$qt6_cmake_dir")"
    fi
    candidate_qt_bin_dir="$qt6_cmake_dir/../../../bin"
    if [[ -d "$candidate_qt_bin_dir" ]]; then
        QT_BIN_DIR="$(cd -- "$candidate_qt_bin_dir" && pwd)"
    fi
fi

if [[ -n "$QT_BIN_DIR" ]]; then
    if command -v cygpath >/dev/null 2>&1; then
        QT_BIN_DIR="$(cygpath -u "$QT_BIN_DIR")"
    fi
    if [[ ! -d "$QT_BIN_DIR" ]]; then
        echo "QT_BIN_DIR does not exist: $QT_BIN_DIR" >&2
        exit 1
    fi
    export PATH="$QT_BIN_DIR:$PATH"
fi

for executable in \
    "$BUILD_DIR/$BUILD_CONFIG/FileAuto.exe" \
    "$BUILD_DIR/$BUILD_CONFIG/FileAuto" \
    "$BUILD_DIR/FileAuto.exe" \
    "$BUILD_DIR/FileAuto" \
    "$BUILD_DIR/Debug/FileAuto.exe" \
    "$BUILD_DIR/Debug/FileAuto"; do
    if [[ -f "$executable" ]]; then
        "$executable"
        exit $?
    fi
done

echo "Build succeeded, but the FileAuto executable was not found in $BUILD_DIR." >&2
exit 1
