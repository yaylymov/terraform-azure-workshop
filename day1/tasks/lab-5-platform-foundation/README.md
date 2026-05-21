# Lab 5 — Platform foundation (consolidated)

> **The Day 1 deliverable.** This single root module reproduces the foundation
> assembled across labs 1–4 (RG, storage, observability, network, Key Vault)
> in **one state file** with rich outputs that Day 2 and Day 3 will consume.

## Why this exists

Labs 1–4 deliberately kept each concern in its own state file so you could
learn one resource type at a time. In a real estate the "platform foundation"
is **one** state file owned by one team. This lab is that aggregated version.

By the end of this lab you should have:

| Resource              | Name pattern                       |
|-----------------------|------------------------------------|
| Resource Group        | `rg-schwarz-tf-{env}-weu`        |
| Storage Account       | `stplatform{env}{random}`        |
| Log Analytics         | `law-schwarz-tf-{env}-weu`       |
| Application Insights  | `ai-schwarz-tf-{env}-weu`        |
| Virtual Network       | `vnet-schwarz-tf-{env}-weu`      |
| Subnets               | `snet-app` · `snet-data` · `snet-pe` |
| Key Vault (platform)  | `kv-platform-{env}-{random}`     |

## Outputs

All values consumed by Day 2 & Day 3 are exposed here:

```hcl
output "resource_group_name"
output "resource_group_location"
output "vnet_id"
output "vnet_name"
output "subnet_ids"          # map: app / data / pe → id
output "law_id"              # diag settings target
output "app_insights_connection_string" (sensitive)
output "platform_kv_id"      # the KV that holds connection metadata
output "platform_kv_uri"
```

## Tasks

1. Copy versions.tf, variables.tf, locals.tf, main.tf, outputs.tf from this
   folder into your own working directory.
2. `terraform init && terraform plan` — review the resource count.
3. `terraform apply` — about 4 minutes.
4. `terraform output` — confirm the values are populated.
5. Push the resulting tfstate to your remote backend (Day 2 Lab 1).

## Reuse on Day 2

Day 2 labs read from this state via:

```hcl
data "terraform_remote_state" "platform" {
  backend = "azurerm"
  config = {
    resource_group_name  = "rg-tfstate"
    storage_account_name = var.tfstate_storage_account
    container_name       = "tfstate"
    key                  = "day1.platform.tfstate"
  }
}
```
