#!/usr/bin/env bash
# Run on the computer that wrote the card, before the first boot.
set -euo pipefail
umask 077
if [[ $# != 1 || ! -f $1/config.txt || ! -f $1/cmdline.txt || ! -f $1/Image ]] ||
   ! grep -Fxq 'kernel=Image' "$1/config.txt" ||
   ! grep -Fq 'root=/dev/mmcblk0p2' "$1/cmdline.txt"; then
    echo 'Usage: ./tools/set-password.sh MOUNTED_BOOT_PARTITION' >&2
    exit 2
fi
file=$1/ssh-password.txt
if [[ -e $file ]]; then
    echo "A password file already exists on this card." >&2
    exit 1
fi
IFS= read -rs -p 'New root password for this card: ' password
echo
IFS= read -rs -p 'Repeat password: ' confirmation
echo
if [[ -z $password || $password != "$confirmation" ]]; then
    echo 'The password was empty or the two entries did not match.' >&2
    exit 1
fi
hash=$(printf '%s\n' "$password" | openssl passwd -6 -stdin)
unset password confirmation
set -C
printf '%s\n' "$hash" > "$file"
echo 'Password hash saved. Safely eject the card before booting the Pi.'
