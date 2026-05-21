# Day 3 · Lab 2 — Managed Identity + RBAC end-to-end

Wire the Function App's UAMI to a Key Vault and a Service Bus queue. Use a Key Vault reference in app settings so the Function reads a secret with zero connection strings in code.

## Learning objectives

- Grant the UAMI `Key Vault Secrets User` on the vault.
- Grant the UAMI `Azure Service Bus Data Sender` on a queue.
- Use `@Microsoft.KeyVault(SecretUri=...)` references in `app_settings`.

## Tasks

1. Reuse the Function App from Lab 1.
2. Add a Key Vault (RBAC mode) and a secret called `some-api-key`.
3. Grant the UAMI access. Add a `depends_on` from the app setting to the role assignment.
4. Add a Service Bus namespace + queue. Grant the UAMI sender access.

## Hints

- Key Vault references resolve at app start, not at apply time. Restart the app after RBAC changes propagate.

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-2-mi-rbac` — try the task first!


## Continuity (upstream state)

In a real estate this lab consumes day2.platform-services.tfstate outputs via `terraform_remote_state` instead of recreating the RG/VNet/LAW. To wire it up:

```hcl
data "terraform_remote_state" "platform" {
  backend = "azurerm"
  config = {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "<your bootstrap SA>"
    container_name       = "tfstate"
    key                  = "day2.platform-services.tfstate"
  }
}
```

Then reference `data.terraform_remote_state.platform.outputs.resource_group_name` etc. in place of locally-declared resources.
