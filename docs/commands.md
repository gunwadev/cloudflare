# Command Cheatsheet

A quick reference for useful commands when managing this project.

## Terraform

**Initialize Project**
```bash
cd terraform-cf
terraform init
```

**Plan Changes (Dry Run)**
```bash
cd terraform-cf
terraform plan -var-file="local.tfvars"
```

**Apply Changes**
```bash
cd terraform-cf
terraform apply -var-file="local.tfvars"
```

**Import Existing Resource**
*Example: Importing an Access Application*
```bash
# Get the Application ID first using the API (see below)
terraform import -var-file="local.tfvars" \
  'cloudflare_zero_trust_access_application.apps["app_key_name"]' \
  <account_id>/<application_id>
```

---

## Cloudflare API (Debugging)

**Setup Environment Variables**
*Reads credentials from your local.tfvars file automatically.*
```bash
export CF_ACCOUNT_ID=$(sed -n 's/cloudflare_account_id *= *"\(.*\)"/\1/p' terraform-cf/local.tfvars)
export CF_API_TOKEN=$(sed -n 's/cloudflare_api_token *= *"\(.*\)"/\1/p' terraform-cf/local.tfvars)
```

**List Access Applications**
```bash
curl -X GET "https://api.cloudflare.com/client/v4/accounts/${CF_ACCOUNT_ID}/access/apps" \
     -H "Authorization: Bearer ${CF_API_TOKEN}" \
     -H "Content-Type: application/json" | jq .
```

**List Access Policies**
```bash
curl -X GET "https://api.cloudflare.com/client/v4/accounts/${CF_ACCOUNT_ID}/access/policies" \
     -H "Authorization: Bearer ${CF_API_TOKEN}" \
     -H "Content-Type: application/json" | jq .
```

**List Access Groups**
```bash
curl -X GET "https://api.cloudflare.com/client/v4/accounts/${CF_ACCOUNT_ID}/access/groups" \
     -H "Authorization: Bearer ${CF_API_TOKEN}" \
     -H "Content-Type: application/json" | jq .
```

---

## Kubernetes (Tunnel)

**Deploy Tunnel**
```bash
kubectl apply -f k8s-tunnel/init-setup/tunnel.yaml
```

**Check Tunnel Status**
```bash
kubectl get pods -l app=cloudflared
kubectl logs -l app=cloudflared
```
