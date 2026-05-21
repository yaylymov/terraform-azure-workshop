# Day 2 · Lab 4 — Cosmos DB (Serverless)

Deploy a serverless Cosmos DB SQL account with one database and one container.

## Learning objectives

- Configure `azurerm_cosmosdb_account` with capabilities = `["EnableServerless"]`.
- Add a SQL database and a SQL container with a partition key.
- Disable local key auth where supported.

## Tasks

1. Use `consistency_policy { consistency_level = "Session" }`.
2. Single geo_location = `var.location`, failover_priority = 0.
3. SQL container with `partition_key_path = "/pk"`.

## Hints

- Serverless accounts can only have one region.

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-4-cosmos` — try the task first!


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
