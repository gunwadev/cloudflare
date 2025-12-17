data "cloudflare_accounts" "main" {
}

data "cloudflare_zone" "main" {
  zone_id = var.cloudflare_zone_id
}
