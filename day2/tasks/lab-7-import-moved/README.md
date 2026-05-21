# Lab 7 — Refactor with `import` and `moved`

Two everyday operations: adopting a portal-created resource into Terraform,
and renaming a resource without destroying it.

## Scenario

A teammate created an Azure Container Registry through the portal six months
ago. You want to bring it under code-management — but **without** a recreate.
Then you decide to rename the resource block to follow your naming convention.

## Steps

1. **Discover.** `az acr list --resource-group <rg> --query "[].id"` — capture the ID.
2. **Write the import block** in main.tf:
   ```hcl
   import {
     to = azurerm_container_registry.legacy
     id = "/subscriptions/.../resourceGroups/<rg>/providers/Microsoft.ContainerRegistry/registries/<name>"
   }
   resource "azurerm_container_registry" "legacy" {
     name                = "<name>"
     resource_group_name = "<rg>"
     location            = "<location>"
     sku                 = "Standard"
     admin_enabled       = false
   }
   ```
3. **Plan.** `terraform plan` should show **0 changes** if your config matches reality.
4. **Apply.** `terraform apply` adopts the resource into state.
5. **Refactor.** Rename the block to `azurerm_container_registry.shared`. Naïvely this would destroy + recreate.
6. **Use `moved` block:**
   ```hcl
   moved {
     from = azurerm_container_registry.legacy
     to   = azurerm_container_registry.shared
   }
   ```
7. **Plan.** `terraform plan` should show **0 changes** — the state entry is renamed in place.

## Bonus

Try the moved block when changing for_each keys, or moving a resource **into**
a module. Both work.
