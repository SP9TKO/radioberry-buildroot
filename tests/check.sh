#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

for board in pi4 pi5; do
    for ref in "external/configs/radioberry_${board}_defconfig" "tests/$board.config"; do
        grep -Fxf "output/$board/.config" "$ref" | diff -U0 "$ref" -
    done
    echo "$board configuration passed"
done
