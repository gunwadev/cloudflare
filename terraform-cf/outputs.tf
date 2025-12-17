output "account_name" {
  value = try(data.cloudflare_accounts.main.result[0].name, "Unknown")
}

output "zone_name" {
  value = data.cloudflare_zone.main.name
}

output "access_group_admins_id" {
  value       = cloudflare_zero_trust_access_group.admins.id
  description = "The ID of the Admins Access Group"
}

output "identity_provider_pin_id" {
  value       = cloudflare_zero_trust_access_identity_provider.pin_login.id
  description = "The ID of the One-Time Pin Identity Provider"
}

output "identity_provider_pin_type" {
  value       = cloudflare_zero_trust_access_identity_provider.pin_login.type
  description = "The Type of the One-Time Pin Identity Provider"
}
