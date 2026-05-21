# Day 2 · Lab 6 — Key Vault (RBAC mode)

Deploy a Key Vault that uses RBAC for authorization (recommended) and store one secret in it.

## Learning objectives

- Use `azurerm_key_vault` with `enable_rbac_authorization = true`.
- Grant yourself `Key Vault Administrator` on the vault.
- Add an `azurerm_key_vault_secret` and confirm it materialises.

## Tasks

1. Soft-delete and purge protection on (defaults).
2. Use `data.azurerm_client_config` to discover your own object_id.
3. Add a `depends_on` between the secret and the role assignment.

## Hints

- Don't disable purge protection — many production policies require it on.

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-6-keyvault` — try the task first!


## Continuity (upstream state)

In a real estate this lab consumes day1.platform.tfstate outputs via `terraform_remote_state` instead of recreating the RG/VNet/LAW. To wire it up:

```hcl
data "terraform_remote_state" "platform" {
  backend = "azurerm"
  config = {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "<your bootstrap SA>"
    container_name       = "tfstate"
    key                  = "day1.platform.tfstate"
  }
}
```

Then reference `data.terraform_remote_state.platform.outputs.resource_group_name` etc. in place of locally-declared resources.
