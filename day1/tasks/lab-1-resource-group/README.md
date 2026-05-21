# Day 1 · Lab 1 — Your first Resource Group

Write the smallest possible Terraform config that creates a single Azure Resource Group and tags it. Inspect the state.

## Learning objectives

- Author a minimal Terraform configuration with provider and resource blocks.
- Run the full Terraform workflow: init → plan → apply → destroy.
- Read `terraform state list` and `terraform state show`.

## Tasks

1. Create `versions.tf`, `variables.tf`, `locals.tf`, `main.tf`, `outputs.tf`.
2. Variables: `env` (string, default "dev"), `location` (string, default "westeurope"), `owner` (string).
3. Build a `local.tags` map containing at least `env`, `owner`, `managed_by = "terraform"`.
4. Deploy a Resource Group named `rg-tfws-<env>-<location_short>` in that location, tagged with `local.tags`.
5. Output the RG's `id` and `location`.
6. Run `terraform plan` and `terraform apply`. Then `terraform state show azurerm_resource_group.this`.
7. Tear it down with `terraform destroy`.

## Hints

- Resource Groups are global names only inside a subscription — they don't need to be globally unique.
- Use `local.base_name` so future labs can reuse the convention.

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-1-resource-group` — try the task first!
