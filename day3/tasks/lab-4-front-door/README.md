# Day 3 · Lab 4 — Azure Front Door (Standard) in front of a Function App

Stand up a Front Door Standard profile with an endpoint and an origin group pointing at the Function App from Lab 1.

## Learning objectives

- Use `azurerm_cdn_frontdoor_profile` (Standard or Premium SKU).
- Configure an `azurerm_cdn_frontdoor_endpoint`.
- Configure an origin group with health probe + load balancing settings.
- Add a default route that forwards everything to the origin group.

## Tasks

1. Use SKU `Standard_AzureFrontDoor`.
2. Origin: the Function App's `default_hostname`.
3. Health probe path `/` every 240 seconds.

## Hints

- Front Door takes ~5 minutes to propagate after apply.

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-4-front-door` — try the task first!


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
