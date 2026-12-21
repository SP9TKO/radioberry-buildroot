#!/bin/sh
set -eu

target=$1
board=$(dirname "$0")

# Refuse a stale, personalized target from an earlier build.
if [ -e "$target/root/.ssh" ] || ! grep -q '^root:\*:' "$target/etc/shadow"; then
    echo "Expected a locked root account without SSH keys. Rebuild in a clean output directory." >&2
    exit 1
fi
install -Dm 0755 "$board/S30ssh-setup" "$target/etc/init.d/S30ssh-setup"
install -Dm 0644 "$board/dropbear" "$target/etc/default/dropbear"
