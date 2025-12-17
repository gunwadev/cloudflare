variable "cloudflare_api_token" {
  type        = string
  description = "The API token for the Cloudflare API"
  sensitive   = true
}

variable "cloudflare_account_id" {
  type        = string
  description = "The Cloudflare Account ID"
}

variable "cloudflare_zone_id" {
  type        = string
  description = "The Cloudflare Zone ID"
}

variable "cloudflare_api_email" {
  type        = string
  description = "The email for the Cloudflare API"
}

variable "google_client_id" {
  type        = string
  description = "Google Client ID for Access Identity Provider"
  sensitive   = true
}

variable "google_client_secret" {
  type        = string
  description = "Google Client Secret for Access Identity Provider"
  sensitive   = true
}

variable "app_user_emails" {
  type        = list(string)
  description = "List of emails for the All Apps access group"
}

variable "domain_1" {
  type        = string
  description = "Primary domain name (e.g. gunwa.dev)"
}
