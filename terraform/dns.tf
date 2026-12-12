resource "cloudflare_dns_record" "wildcard" {
  zone_id = var.zone_id
  name    = "*.${var.domain}"
  type    = "A"
  content = var.caddy_ip
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "ssh" {
  zone_id = var.zone_id
  name    = "${var.ssh_subdomain}.${var.domain}"
  type    = "A"
  content = var.host_ip
  ttl     = 1
  proxied = false
}
