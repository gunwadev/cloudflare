# Cloudflare Zero Trust Terraform

This directory contains Terraform configuration for managing Cloudflare Zero Trust resources (Access Groups, Applications, Identity Providers).

## Setup

1.  **Create API Token**
    Create a token with the following permissions:
    *   **Account - Account Settings**: Read
    *   **Account - Access: Apps and Policies**: Edit
    *   **Account - Access: Organizations, Identity Providers, and Groups**: Edit
    *   **Zone - Zone**: Read
    *   **Zone - DNS**: Edit

2.  **Configure Variables**
    Copy `terraform.tfvars.example` to `local.tfvars` and fill in your values:
    ```bash
    cp terraform.tfvars.example local.tfvars
    ```

3.  **App Configuration**
    Define your applications in `apps/apps-config.yml` (copy from `apps/apps-config.example.yml`).

## Commands

**Initialize:**
```bash
terraform init
```

**Plan:**
```bash
terraform plan -var-file="local.tfvars"
```

**Apply:**
```bash
terraform apply -var-file="local.tfvars"
```
