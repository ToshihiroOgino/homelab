#!/bin/sh
set -eu
repo=$(cd "$(dirname "$0")/.." && pwd)
sed "s|@REPO@|$repo|g" "$repo/cron/crontab" | crontab -
crontab -l
