#!/bin/bash

# Load credentials from local.tfvars
export CF_ACCOUNT_ID=$(sed -n 's/cloudflare_account_id *= *"\(.*\)"/\1/p' terraform-cf/local.tfvars)
export CF_API_TOKEN=$(sed -n 's/cloudflare_api_token *= *"\(.*\)"/\1/p' terraform-cf/local.tfvars)
export CF_ZONE_ID=$(sed -n 's/cloudflare_zone_id *= *"\(.*\)"/\1/p' terraform-cf/local.tfvars)

echo "--------------------------------------------------------"
echo "Fetching Cloudflare Resources for Import..."
echo "Account ID: $CF_ACCOUNT_ID"
echo "--------------------------------------------------------"

# 1. Access Groups
echo ""
echo "### Access Groups ###"
echo "Import Command Format: terraform import cloudflare_zero_trust_access_group.<name> <account_id>/<group_id>"
echo ""
curl -s -X GET "https://api.cloudflare.com/client/v4/accounts/${CF_ACCOUNT_ID}/access/groups" \
     -H "Authorization: Bearer ${CF_API_TOKEN}" \
     -H "Content-Type: application/json" | \
     jq -r '.result[] | "Name: \(.name)\nID:   \(.id)\ncmd:  terraform import cloudflare_zero_trust_access_group.example \( .uid )"' 

# 2. Access Identity Providers
echo ""
echo "--------------------------------------------------------"
echo "### Identity Providers ###"
echo "Import Command Format: terraform import cloudflare_zero_trust_access_identity_provider.<name> <account_id>/<provider_id>"
echo ""
curl -s -X GET "https://api.cloudflare.com/client/v4/accounts/${CF_ACCOUNT_ID}/access/identity_providers" \
     -H "Authorization: Bearer ${CF_API_TOKEN}" \
     -H "Content-Type: application/json" | \
     jq -r '.result[] | "Name: \(.name) (\(.type))\nID:   \(.id)\ncmd:  terraform import cloudflare_zero_trust_access_identity_provider.example \( .id )"'

# 3. Access Applications
echo ""
echo "--------------------------------------------------------"
echo "### Access Applications ###"
echo "Import Command Format: terraform import cloudflare_zero_trust_access_application.apps[\"<app_key>\"] <account_id>/<app_id>"
echo ""
curl -s -X GET "https://api.cloudflare.com/client/v4/accounts/${CF_ACCOUNT_ID}/access/apps" \
     -H "Authorization: Bearer ${CF_API_TOKEN}" \
     -H "Content-Type: application/json" | \
     jq -r '.result[] | "Name: \(.name)\nDomain: \(.domain)\nID:     \(.id)\ncmd:    terraform import cloudflare_zero_trust_access_application.apps[\"KEY_NAME\"] \( .id )"'

# 4. Access Policies (Reusable)
echo ""
echo "--------------------------------------------------------"
echo "### Access Policies (Reusable) ###"
echo "Import Command Format: terraform import cloudflare_zero_trust_access_policy.<name> <account_id>/<policy_id>"
echo ""
curl -s -X GET "https://api.cloudflare.com/client/v4/accounts/${CF_ACCOUNT_ID}/access/policies" \
     -H "Authorization: Bearer ${CF_API_TOKEN}" \
     -H "Content-Type: application/json" | \
     jq -r '.result[] | "Name: \(.name)\nID:   \(.id)\ncmd:  terraform import cloudflare_zero_trust_access_policy.example \( .id )"'

echo ""
echo "--------------------------------------------------------"
