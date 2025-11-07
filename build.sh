#!/bin/bash 

set -e

SCRIPT_PATH=$(readlink -f "$0")
BASE_DIR=$(dirname "$SCRIPT_PATH")
BUILD_DIR="$BASE_DIR/build"

echo "BUILDING"
if [ ! -d "$BUILD_DIR" ]; then
    echo "Build dir doesn't exist, creating one now"
    mkdir -p "$BUILD_DIR"
fi

cd "$BUILD_DIR"

## build isntructions
cmake -G "Unix Makefiles" "$BASE_DIR"
make -j$(nproc)
