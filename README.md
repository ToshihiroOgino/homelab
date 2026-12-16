# Homelab

Self-hosted services on a Linux server.

## Architecture

![architecture](figure/architecture.png)

## Setup notes

1. Install mise, Docker and Tailscale, then `make install`
2. Create config files from the `*.example` files
3. Create a Zero Trust team and an R2 bucket for the OpenTofu state
4. `make tofu-init`, `make tofu-plan`, then `make tofu-apply`
5. `make up`
6. [Set up backups](vaultwarden/backup/README.md), then `make auto-backup`
7. On clients, sign in to your Zero Trust team with WARP, using an email in `warp_emails`
8. Optional, to reach Vaultwarden over Tailscale: on the server run `sudo tailscale set --advertise-routes=<CADDY_IP>/32` and approve the route in the admin console (Linux clients also need `--accept-routes`)
