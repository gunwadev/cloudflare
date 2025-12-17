# Cloudflare Zero Trust HomeLab

This repository contains Infrastructure as Code (IaC) for managing a Cloudflare Zero Trust environment for a homelab. It uses Terraform to automate the creation of Access Groups, Identity Providers (Google OAuth), and Access Applications.

## Features

*   **Identity Provider Integration**: Automates Google OAuth setup for Cloudflare Access.
*   **Dynamic Application Management**: Define applications in a simple YAML file (`apps/apps-config.yml`) without touching Terraform code.
*   **Access Policies**: Reusable policies (e.g., "Team List" + Google Auth) applied automatically to apps.
*   **Secure**: Sensitive data (tokens, emails, domains) are kept out of the repo using `local.tfvars` and `.gitignore`.

## Structure

*   `terraform-cf/`: Main Terraform configuration.
*   `apps/`: Application configuration (YAML).
*   `k8s-tunnel/`: (Optional) Kubernetes Cloudflare Tunnel configurations.

## Getting Started

1.  **Clone the repo**.
2.  **Configure Credentials**:
    *   Navigate to `terraform-cf/`.
    *   Copy `terraform.tfvars.example` to `local.tfvars`.
    *   Fill in your Cloudflare API Token, Account ID, and Google OAuth credentials.
3.  **Define Apps**:
    *   Navigate to `apps/`.
    *   Copy `apps-config.example.yml` to `apps-config.yml`.
    *   Add your services (e.g., Plex, Grafana).
4.  **Deploy**:
    ```bash
    cd terraform-cf
    terraform init
    terraform apply -var-file="local.tfvars"
    ```

## License

MIT
