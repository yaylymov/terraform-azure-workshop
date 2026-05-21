# Day 2 · Lab 5 — Service Bus

Deploy a Standard Service Bus namespace with one queue, one topic and two subscriptions.

## Learning objectives

- Use `azurerm_servicebus_namespace` (Standard).
- Add `azurerm_servicebus_queue` and `azurerm_servicebus_topic`.
- Use `for_each` to deploy two subscriptions.

## Tasks

1. Queue named `orders` with `max_delivery_count = 10`.
2. Topic named `events`.
3. Two subscriptions: `audit` (forward to nothing) and `billing` (max_delivery_count = 5).

## Hints

- Premium SKU is required for VNet integration; Standard is enough for the lab.

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-5-servicebus` — try the task first!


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
