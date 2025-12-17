locals {
  raw_yaml       = file("${path.module}/../apps/apps-config.yml")
  processed_yaml = replace(local.raw_yaml, "$domain_1", var.domain_1)
  apps_config    = yamldecode(local.processed_yaml).apps
}

resource "cloudflare_zero_trust_access_application" "apps" {
  for_each = local.apps_config

  account_id           = var.cloudflare_account_id
  name                 = each.value.name
  domain               = each.value.domain
  type                 = each.value.type
  session_duration     = each.value.session_duration
  app_launcher_visible = each.value.app_launcher_visible

  policies = [
    for policy in each.value.policies : {
      id = policy.id == "emails_policy" ? cloudflare_zero_trust_access_policy.emails_policy.id : policy.id
    }
  ]
}
