variable "account_id" {
  type = string
}

variable "zone_id" {
  type = string
}

variable "domain" {
  type = string
}

variable "ssh_subdomain" {
  type = string
}

variable "host_ip" {
  type = string
}

variable "caddy_ip" {
  type = string
}

variable "warp_emails" {
  type = list(string)
}
