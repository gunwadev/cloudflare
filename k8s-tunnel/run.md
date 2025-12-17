# Kubernetes Cloudflare Tunnel Guide

This directory contains resources to deploy a Cloudflare Tunnel (cloudflared) inside a Kubernetes cluster. This allows you to expose internal services (like the provided `httpbin` example) to the internet securely via Cloudflare Zero Trust, without opening ports on your firewall.

> **Note:** This setup is running on a **K3s cluster on Raspberry Pis**. The example manifests (based on Cloudflare's documentation) have been slightly modified to ensure compatibility with this environment (ARM architecture support).

## Prerequisites

Before proceeding, ensure you have:
1.  **A running Kubernetes cluster** (local or remote).
2.  **`kubectl` installed and configured** to talk to your cluster.
3.  **`envsubst` installed** (usually part of `gettext` package) for variable substitution.
4.  **A Cloudflare Tunnel Token**. You can get this by creating a tunnel in the Cloudflare Dashboard (Zero Trust > Access > Tunnels).

## Configuration

1.  Create a `.env` file in this directory (or rename `example.env`):
    ```bash
    cp example.env .env
    ```
2.  Paste your tunnel token into `.env`:
    ```
    cf_token=eyJhIjoi...
    ```

## Usage

### 1. Deploy Test Service (Optional)
Deploy a simple `httpbin` service to test connectivity.
```bash
kubectl create -f example/httpbin.yaml -f example/httpbinsvc.yaml
```

### 2. Deploy Tunnel Secret
This command reads your token from `.env` and creates a Kubernetes Secret named `tunnel-token`.
```bash
export cf_token=$(cat .env | grep cf_token | cut -d '=' -f 2) && envsubst < init-setup/tunnel-token.yaml | kubectl apply -f -
```

### 3. Deploy Tunnel
Deploy the `cloudflared` deployment (ensure `init-setup/tunnel.yaml` exists and is configured).
```bash
kubectl apply -f init-setup/tunnel.yaml
```

## Verify
Check if the tunnel pod is running:
```bash
kubectl get pods
```
Check logs to see if it connected to Cloudflare:
```bash
kubectl logs -l app=cloudflared
```

## Teardown
To remove the example service:
```bash
kubectl delete -f example/httpbin.yaml -f example/httpbinsvc.yaml
```
