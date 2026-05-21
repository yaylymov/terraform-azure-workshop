# Step 1 — adopt the existing ACR
import {
  to = azurerm_container_registry.shared
  id = "/subscriptions/${var.subscription_id}/resourceGroups/${var.rg_name}/providers/Microsoft.ContainerRegistry/registries/${var.acr_name}"
}

# Step 2 — rename from .legacy to .shared without destroy
moved {
  from = azurerm_container_registry.legacy
  to   = azurerm_container_registry.shared
}

resource "azurerm_container_registry" "shared" {
  name                = var.acr_name
  resource_group_name = var.rg_name
  location            = var.location
  sku                 = "Standard"
  admin_enabled       = false
  tags = {
    managed_by = "terraform"
    workload   = "terraform-workshop"
  }
}
