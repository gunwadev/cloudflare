# Application Configuration Guide

This project uses a data-driven approach to manage Cloudflare Access Applications. Instead of writing Terraform code for each application, you simply define them in a YAML file.

## Workflow

1.  **Define**: You add an app entry to `apps/apps-config.yml`.
2.  **Decode**: Terraform reads this file and decodes the YAML into a map.
3.  **Iterate**: The `terraform-cf/applications.tf` file uses a `for_each` loop to create a `cloudflare_zero_trust_access_application` resource for every entry in that map.

## Configuration File (`apps/apps-config.yml`)

This file is **git-ignored** to keep your specific domains and app names private. Use `apps/apps-config.example.yml` as a template.

### Structure

```yaml
apps:
  # Unique key for Terraform state (e.g. "plex", "grafana")
  my_app_key:
    name: "My App Name"           # Visible name in Cloudflare Launcher
    domain: "app.$domain_1"       # Domain name (supports variables)
    type: "self_hosted"           # Usually "self_hosted"
    session_duration: "24h"       # How long login lasts
    app_launcher_visible: true    # Show in the App Launcher?
    policies:                     # List of Access Policies to apply
      - id: "emails_policy"       # References a policy ID (or "emails_policy" shortcut)
```

## Variables

To keep the config dynamic and private, we support variable substitution.

*   **`$domain_1`**: Replaced by the value of `var.domain_1` from your `local.tfvars`.
    *   *Example:* If `domain_1 = "example.com"`, then `app.$domain_1` becomes `app.example.com`.

## Adding a New App

1.  Open `apps/apps-config.yml`.
2.  Add a new block under `apps:`:
    ```yaml
    wiki:
      name: "Internal Wiki"
      domain: "wiki.$domain_1"
      type: "self_hosted"
      session_duration: "24h"
      app_launcher_visible: true
      policies:
        - id: "emails_policy"
    ```
3.  Run Terraform:
    ```bash
    cd terraform-cf
    terraform apply -var-file="local.tfvars"
    ```

## Behind the Scenes

The magic happens in `terraform-cf/applications.tf`.

1.  It reads the YAML file string.
2.  It uses `replace()` to swap `$domain_1` with your actual domain variable.
3.  It uses `yamldecode()` to convert the string into a Terraform map.
4.  It creates resources dynamically based on that map.
