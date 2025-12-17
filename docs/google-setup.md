# Google OAuth Setup Guide

This guide details how to set up Google as an Identity Provider for Cloudflare Access.

## 1. Configure Google Cloud Console

1.  **Navigate to Console**: Go to [Google Cloud Console](https://console.cloud.google.com/).
2.  **Select Project**: Create a new project (e.g., "HomeLab Access") or select an existing one.

## 2. Configure Consent Screen

1.  Go to **APIs & Services > OAuth consent screen**.
2.  **User Type**: Select **External** (unless you have a Google Workspace organization, then Internal is fine).
3.  **App Information**:
    *   **App Name**: "Cloudflare Access" (or your preference).
    *   **User Support Email**: Your email.
    *   **Developer Contact Information**: Your email.
4.  **Scopes**: You can skip adding scopes for basic login.
5.  **Test Users**: Add your own email address so you can test logging in.

## 3. Create Credentials

1.  Go to **APIs & Services > Credentials**.
2.  Click **Create Credentials** > **OAuth client ID**.
3.  **Application Type**: Select **Web application**.
4.  **Name**: "Cloudflare Access".
5.  **Authorized Redirect URIs**:
    *   You need your Cloudflare Team Domain.
    *   Format: `https://<your-team-domain>.cloudflareaccess.com/cdn-cgi/access/callback`
    *   *To find your team domain*: Go to Cloudflare Zero Trust Dashboard > Settings > Custom Pages (or General).
6.  Click **Create**.

## 4. Configure Terraform

1.  Copy the **Client ID** and **Client Secret** displayed.
2.  Add them to your `local.tfvars` file in the `terraform-cf` directory:

    ```hcl
    google_client_id     = "YOUR_CLIENT_ID"
    google_client_secret = "YOUR_CLIENT_SECRET"
    ```

## Troubleshooting

*   **Error 400: redirect_uri_mismatch**:
    *   This means the URL in your browser address bar does not *exactly* match the one you put in Google Console.
    *   Check for `http` vs `https`.
    *   Check for trailing slashes.
    *   Ensure it ends with `/cdn-cgi/access/callback`.
