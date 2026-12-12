# Homelab

Self-hosted services on a Linux server, reachable only through Cloudflare WARP.

## Architecture

```mermaid
flowchart LR
    client["Client (WARP)"] --> cf[Cloudflare]
    cf -- Tunnel --> cloudflared

    subgraph server[Linux server]
        cloudflared --> caddy[Caddy]
        cloudflared --> ssh[SSH]
        caddy --> vaultwarden
        caddy --> others[other services]
    end

    vaultwarden -. backup .-> r2[(R2)]
```

## Setup notes

- `terraform/.env`: `CLOUDFLARE_API_TOKEN` and the R2 state key (`AWS_*`)
- `cloudflared/.env`: `tofu output -raw tunnel_token`
- Backups: see [backup/README.md](backup/README.md)

| API token for | Permissions                                                          |
| ------------- | -------------------------------------------------------------------- |
| OpenTofu      | Cloudflare Tunnel, Zero Trust, Access: Apps and Policies, DNS (Edit) |
| Caddy         | DNS (Edit), Zone (Read)                                              |
