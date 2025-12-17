# Export variables if not already set
export CF_ACCOUNT_ID=$(sed -n 's/cloudflare_account_id *= *"\(.*\)"/\1/p' terraform-cf/local.tfvars)
export CF_API_TOKEN=$(sed -n 's/cloudflare_api_token *= *"\(.*\)"/\1/p' terraform-cf/local.tfvars)


curl -X GET "https://api.cloudflare.com/client/v4/accounts/${CF_ACCOUNT_ID}/access/policies" \
     -H "Authorization: Bearer ${CF_API_TOKEN}" \
     -H "Content-Type: application/json" | jq .

# List Access Applications
curl -X GET "https://api.cloudflare.com/client/v4/accounts/${CF_ACCOUNT_ID}/access/apps" \
     -H "Authorization: Bearer ${CF_API_TOKEN}" \
     -H "Content-Type: application/json" | jq .
