#!/bin/sh
set -eu
umask 077
dir=$(cd "$(dirname "$0")" && pwd)
dst="$dir/backups"
file="$dst/$(date +%F_%H%M%S).tar.gz"

cd "$dir"
mkdir -p "$dst"
trap 'rm -f "$file.tmp"; docker start vaultwarden' EXIT
docker stop vaultwarden
tar czf "$file.tmp" --exclude='./rsa_key*' -C vw-data .
mv "$file.tmp" "$file"
trap - EXIT
docker start vaultwarden

find "$dst" -name '*.tar.gz' -mtime +30 -delete
"$dir/../backup/upload.sh" vaultwarden "$file"
