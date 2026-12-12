#!/bin/sh
# Usage: upload.sh <service> <file>
set -eu
service=$1
file=$2
set -a
. "$(dirname "$0")/.env"
set +a

export RCLONE_CONFIG_R2_TYPE=s3
export RCLONE_CONFIG_R2_PROVIDER=Cloudflare
export RCLONE_CONFIG_R2_ACCESS_KEY_ID="$R2_ACCESS_KEY_ID"
export RCLONE_CONFIG_R2_SECRET_ACCESS_KEY="$R2_SECRET_ACCESS_KEY"
export RCLONE_CONFIG_R2_ENDPOINT="https://$R2_ACCOUNT_ID.r2.cloudflarestorage.com"
export RCLONE_CONFIG_R2_NO_CHECK_BUCKET=true
# rclone 1.60 gets 501 from R2 on the HEAD after upload
export RCLONE_CONFIG_R2_NO_HEAD=true
export RCLONE_CONFIG=/dev/null

rclone copyto "$file" "r2:$R2_BUCKET/$service/$(basename "$file")"
