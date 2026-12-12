resource "cloudflare_zero_trust_device_settings" "this" {
  account_id            = var.account_id
  gateway_proxy_enabled = true
}

resource "cloudflare_zero_trust_device_default_profile" "this" {
  account_id = var.account_id
  include = [{
    address     = "${var.caddy_ip}/32"
    description = "caddy"
    }, {
    address     = "${var.host_ip}/32"
    description = "ssh"
  }]
}

resource "cloudflare_zero_trust_access_policy" "warp_enroll" {
  account_id = var.account_id
  name       = "WARP enrollment"
  decision   = "allow"
  include = [for email in var.warp_emails : {
    email = { email = email }
  }]
}

resource "cloudflare_zero_trust_access_application" "warp" {
  account_id = var.account_id
  name       = "Warp Login App"
  type       = "warp"
  policies = [{
    id         = cloudflare_zero_trust_access_policy.warp_enroll.id
    precedence = 1
  }]
}
