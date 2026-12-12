FROM caddy:2
ARG TARGETARCH
ADD --chmod=755 "https://caddyserver.com/api/download?os=linux&arch=${TARGETARCH}&p=github.com/caddy-dns/cloudflare" /usr/bin/caddy
