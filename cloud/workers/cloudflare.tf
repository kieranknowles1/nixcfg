variable "account_id" {
  type      = string
  sensitive = true
}

variable "zone_id" {
  type      = string
  sensitive = true
}

variable "fqdn" {
  type        = string
  description = "Full domain name to host the garden at"
}

variable "worker_name" {
  type        = string
  description = "Worker name to serve"
}

resource "cloudflare_workers_custom_domain" "garden_domain" {
  account_id = var.account_id
  zone_id    = var.zone_id
  hostname   = var.fqdn
  service    = var.worker_name
  # TODO: Cloudflare sets this, deprecated on tofu side but tofu wants to replace
  # otherwise
  environment = "production"
}
