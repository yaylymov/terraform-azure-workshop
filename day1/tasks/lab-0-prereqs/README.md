# Day 1 · Lab 0 — Prerequisites & Azure login

This isn't really a Terraform lab — it's the setup that makes every other lab work.

## Goals

- Install the required tools.
- Authenticate to Azure.
- Verify your sandbox subscription.

## Steps

1. Install Terraform `>= 1.6` and Azure CLI `>= 2.55`.
2. Log in:
   ```powershell
   az login
   az account list -o table
   az account set --subscription "<your-sub-id-or-name>"
   az account show
   ```
3. (Optional) Set the env var so you don't pass it on every command:
   ```powershell
   $env:ARM_SUBSCRIPTION_ID = "$((az account show --query id -o tsv))"
   ```
4. Verify Terraform sees the provider:
   ```powershell
   mkdir hello-tf; cd hello-tf
   @'
   terraform { required_providers { azurerm = { source = "hashicorp/azurerm", version = "~> 3.110" } } }
   provider "azurerm" { features {} }
   '@ | Out-File main.tf -Encoding utf8
   terraform init
   ```

If `terraform init` succeeds, you're ready for Lab 1.
