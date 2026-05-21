# Day 1 · Lab 4 — VNet, subnets and an NSG

Build a small Azure network. One VNet, three subnets (`app`, `data`, `pe`), and a default-deny NSG on the `app` subnet.

## Learning objectives

- Use `for_each` to deploy multiple subnets from a `map(object)` variable.
- Use `azurerm_network_security_group` and associate it with one subnet.
- Reason about CIDR planning.

## Tasks

1. Add a `subnets` variable: `map(object({ cidr = string }))`. Default to `{ app = { cidr = "10.40.1.0/24" }, data = { cidr = "10.40.2.0/24" }, pe = { cidr = "10.40.3.0/24" } }`.
2. Add `azurerm_virtual_network` with address space `10.40.0.0/16`.
3. Add `azurerm_subnet` using `for_each = var.subnets`.
4. Add a single NSG and an `azurerm_subnet_network_security_group_association` only for the `app` subnet.
5. Output the VNet id and a map of subnet ids by name.

## Hints

- Be careful: an NSG cannot be associated with the GatewaySubnet or AzureBastionSubnet.
- `for_each` over a map gives you `each.key` (the name) and `each.value` (the object).

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-4-network` — try the task first!
