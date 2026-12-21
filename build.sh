#!/usr/bin/env bash
set -euo pipefail
board=${1-}
action=${2-build}
[[ $# -le 2 && $board =~ ^pi[45]$ && $action =~ ^(build|configure)$ ]] ||
    { echo "Usage: $0 pi4|pi5 [build|configure]" >&2; exit 2; }

cd "$(dirname "$0")"
out="$PWD/output/$board"
mkdir -p "$out/logs" .work/downloads .work/packages
exec 9>"$out/.build.lock"
flock 9

br=buildroot-2026.11
src="$PWD/.work/downloads/$br.tar.xz"
sha=55ca95e9c864403ebd87e346110a68d8c079644e9922cd886872674e4797d616
file=$src
if [[ ! -f $src ]]; then
    file="$src.$board"
    curl -fsSL --retry 3 "https://buildroot.org/downloads/$br.tar.xz" -o "$file"
fi
echo "$sha  $file" | sha256sum -c -
[[ $file == "$src" ]] || mv "$file" "$src"

docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp -e BR2_DL_DIR=/packages \
    -v "$src:/br.tar.xz:ro" -v "$PWD/external:/external:ro" \
    -v "$PWD/.work/packages:/packages" -v "$out:/out" \
    registry.gitlab.com/buildroot.org/buildroot/base:20250218.2110@sha256:340aa0de68e8e13e4eca70a00aaf94ec68d3a3891c28f3e7495d844829a8c958 \
    bash -eo pipefail -c '
        tar xf /br.tar.xz -C /tmp
        cd "/tmp/$1"
        make O=/out BR2_EXTERNAL=/external "radioberry_${2}_defconfig"
        [[ $3 == build ]] || exit 0
        make O=/out BR2_EXTERNAL=/external
        cat /out/build/linux-custom/include/config/kernel.release
        cd /out/images
        test -s sdcard.img
        sha256sum sdcard.img | tee sdcard.img.sha256
        sha256sum -c sdcard.img.sha256
    ' _ "$br" "$board" "$action" 2>&1 | tee "$out/logs/$action-$(date +%s%N).log"
