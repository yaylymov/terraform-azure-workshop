resource "azurerm_resource_group" "hub" {
  name     = "rg-${local.base_name}-hub"
  location = var.location
  tags     = local.tags
}

resource "azurerm_resource_group" "spoke" {
  name     = "rg-${local.base_name}-spoke"
  location = var.location
  tags     = local.tags
}

module "hub_network" {
  source              = "./modules/network"
  name                = "${local.base_name}-hub"
  resource_group_name = azurerm_resource_group.hub.name
  location            = azurerm_resource_group.hub.location
  address_space       = ["10.10.0.0/16"]
  subnets = {
    gw    = { cidr = "10.10.0.0/24" }
    fw    = { cidr = "10.10.1.0/24" }
    share = { cidr = "10.10.2.0/24" }
  }
  tags = local.tags
}

module "spoke_network" {
  source              = "./modules/network"
  name                = "${local.base_name}-spoke"
  resource_group_name = azurerm_resource_group.spoke.name
  location            = azurerm_resource_group.spoke.location
  address_space       = ["10.20.0.0/16"]
  subnets = {
    app  = { cidr = "10.20.1.0/24" }
    data = { cidr = "10.20.2.0/24" }
    pe   = { cidr = "10.20.3.0/24" }
  }
  tags = local.tags
}
