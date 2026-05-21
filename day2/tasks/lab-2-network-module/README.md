# Day 2 · Lab 2 — Your first reusable module

Refactor the Day 1 Lab 4 network code into a real module under `modules/network/`. Consume it from a root config and prove that two networks can be deployed from the same module with different inputs.

## Learning objectives

- Author a module with `variables.tf`, `main.tf`, `outputs.tf`, `versions.tf`, `README.md`.
- Consume a local module via `source = "./modules/network"`.
- Use `for_each` inside the module to iterate over subnets.

## Tasks

1. Module inputs: `name`, `resource_group_name`, `location`, `address_space (list(string))`, `subnets (map(object))`, `tags (map)`.
2. Module outputs: `vnet_id`, `subnet_ids` map.
3. Root config: create two RGs (`hub`, `spoke`) and call the module twice with different inputs.
4. Run `terraform plan` and confirm the graph shows two independent VNets.

## Hints

- Modules don't need their own provider block — they inherit it.
- When you change a module file, you must re-run `terraform init` (or `init -upgrade`).

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-2-network-module` — try the task first!
