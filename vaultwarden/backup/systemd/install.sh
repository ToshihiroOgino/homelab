#!/bin/sh
set -eu
repo=$(cd "$(dirname "$0")/../../.." && pwd)
units="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"
mkdir -p "$units"
sed "s|@REPO@|$repo|g" "$repo/vaultwarden/backup/systemd/vaultwarden-backup.service" > "$units/vaultwarden-backup.service"
cp "$repo/vaultwarden/backup/systemd/vaultwarden-backup.timer" "$units/"
loginctl enable-linger
systemctl --user daemon-reload
systemctl --user enable --now vaultwarden-backup.timer
systemctl --user list-timers --no-pager vaultwarden-backup.timer
