# Homelab

Self-hosted services on a Linux server, reachable only through Cloudflare WARP.

## Architecture

![architecture](figure/architecture.png)

## Setup notes

- `terraform/.env`: `CLOUDFLARE_API_TOKEN` and the R2 state key (`AWS_*`)
- `cloudflared/.env`: `tofu output -raw tunnel_token`
- Tailscale: fallback for Cloudflare
- Backups: see [backup/README.md](backup/README.md)

| API token for | Permissions                                                          |
| ------------- | -------------------------------------------------------------------- |
| OpenTofu      | Cloudflare Tunnel, Zero Trust, Access: Apps and Policies, DNS (Edit) |
| Caddy         | DNS (Edit), Zone (Read)                                              |
