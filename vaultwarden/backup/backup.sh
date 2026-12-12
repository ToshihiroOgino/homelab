#!/bin/sh
set -eu
umask 077
dir=$(cd "$(dirname "$0")" && pwd)
dst="$dir/archives"
file="$dst/$(date +%F_%H%M%S).tar.gz"

docker info >/dev/null 2>&1 || { echo "docker is not running" >&2; exit 1; }

exec 9<"$0"
flock -n 9 || { echo "another backup is running" >&2; exit 1; }

cd "$dir"
mkdir -p "$dst"
trap 'rm -f "$file.tmp"; echo "backup failed, restarting vaultwarden" >&2; docker compose start vaultwarden' EXIT
trap 'exit 1' INT TERM HUP
docker compose stop vaultwarden
tar czf "$file.tmp" --exclude='./rsa_key*' --exclude='./icon_cache' --exclude='./tmp' --exclude='./db.sqlite3-shm' -C ../vw-data .
mv "$file.tmp" "$file"
trap - EXIT
docker compose start vaultwarden

find "$dst" -name '*.tar.gz' -mtime +30 -delete
. "$dir/.env"
export RCLONE_CONFIG_R2_TYPE=s3
export RCLONE_CONFIG_R2_PROVIDER=Cloudflare
export RCLONE_CONFIG_R2_ACCESS_KEY_ID="$R2_ACCESS_KEY_ID"
export RCLONE_CONFIG_R2_SECRET_ACCESS_KEY="$R2_SECRET_ACCESS_KEY"
export RCLONE_CONFIG_R2_ENDPOINT="https://$R2_ACCOUNT_ID.r2.cloudflarestorage.com"
export RCLONE_CONFIG_R2_NO_CHECK_BUCKET=true
# rclone 1.60 gets 501 from R2 on the HEAD after upload
export RCLONE_CONFIG_R2_NO_HEAD=true
export RCLONE_CONFIG=/dev/null

rclone copyto "$file" "r2:$R2_BUCKET/vaultwarden/$(basename "$file")" || { echo "upload failed, local backup: $file" >&2; exit 1; }
