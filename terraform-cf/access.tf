# Access Group for Administrators (You)
resource "cloudflare_zero_trust_access_group" "admins" {
  account_id = var.cloudflare_account_id
  name       = "Admins"

  include = [{
    email = {
      email = var.cloudflare_api_email
    }
  }]
}

# Access Group for Team List (Restrictive)
resource "cloudflare_zero_trust_access_group" "team_list" {
  account_id = var.cloudflare_account_id
  name       = "Team List"

  include = [
    for email in var.app_user_emails : {
      email = { email = email }
    }
  ]
}

# Identity Provider: One-Time Pin (Default)
resource "cloudflare_zero_trust_access_identity_provider" "pin_login" {
  account_id = var.cloudflare_account_id
  name       = "One-Time Pin"
  type       = "onetimepin"
  config     = {} # Empty object as required by "object required" error
}

# Identity Provider: Google
resource "cloudflare_zero_trust_access_identity_provider" "google" {
  account_id = var.cloudflare_account_id
  name       = "Google"
  type       = "google"
  config = {
    client_id     = var.google_client_id
    client_secret = var.google_client_secret
  }
}

# Reusable Policy: Emails (Google Auth)
resource "cloudflare_zero_trust_access_policy" "emails_policy" {
  account_id = var.cloudflare_account_id
  name       = "emails"
  decision   = "allow"

  # Include the existing Access Group "Team List"
  include = [{
    group = {
      id = cloudflare_zero_trust_access_group.team_list.id
    }
  }]

  # Require Google Authentication
  require = [{
    login_method = {
      id = cloudflare_zero_trust_access_identity_provider.google.id
    }
  }]
}
