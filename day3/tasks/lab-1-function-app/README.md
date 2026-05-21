# Day 3 · Lab 1 — Linux Function App (Premium)

Deploy a Premium-plan Linux Function App with VNet integration enabled. Attach a User-Assigned Managed Identity (UAMI) instead of a system-assigned one.

## Learning objectives

- Use `azurerm_service_plan` (EP1, Linux).
- Use `azurerm_linux_function_app` with `virtual_network_subnet_id` for VNet integration.
- Attach a UAMI via `identity { type = "UserAssigned", identity_ids = [...] }`.

## Tasks

1. Pre-create a VNet + subnet for VNet integration (delegated to `Microsoft.Web/serverFarms`).
2. Create a UAMI in the same RG.
3. Hook the Function App up to a Storage Account (required by the Functions runtime).
4. Install the AAD-based storage settings: `AzureWebJobsStorage__credential = "managedidentity"` and `AzureWebJobsStorage__accountName = <name>`.

## Hints

- You must delegate the integration subnet to `Microsoft.Web/serverFarms` or VNet integration won't enable.

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-1-function-app` — try the task first!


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
