# Day 2 · Lab 3 — Redis Cache & App Configuration

Deploy an Azure Cache for Redis (Basic) and an Azure App Configuration store. Push two sample keys into App Configuration via Terraform.

## Learning objectives

- Use `azurerm_redis_cache` with the Basic SKU.
- Use `azurerm_app_configuration` with the `standard` SKU.
- Use `azurerm_app_configuration_key` to manage keys declaratively.

## Tasks

1. Add `azurerm_redis_cache.this`: Basic, C0 capacity, non-SSL disabled.
2. Add `azurerm_app_configuration.this` with `local_auth_enabled = false` (AAD only).
3. Grant your user the `App Configuration Data Owner` role on the store.
4. Add two `azurerm_app_configuration_key`: `app:greeting = "hello"` and a feature flag `Beta`.

## Hints

- You may need to wait ~1 min after creating the App Config store before pushing keys, due to role propagation.

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-3-redis-appconfig` — try the task first!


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
