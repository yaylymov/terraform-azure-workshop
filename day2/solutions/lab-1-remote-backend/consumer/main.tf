resource "azurerm_resource_group" "demo" {
  name     = "rg-tfws-remote-state-demo"
  location = "westeurope"
  tags     = { managed_by = "terraform" }
}
