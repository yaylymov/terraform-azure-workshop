data "azurerm_client_config" "current" {}

resource "random_string" "suffix" {
  length  = 4
  special = false
  upper   = false
}

resource "azurerm_resource_group" "this" {
  name     = "rg-${local.base_name}-data"
  location = var.location
  tags     = local.tags
}

resource "azurerm_redis_cache" "this" {
  name                          = "redis-${local.base_name}-${random_string.suffix.result}"
  resource_group_name           = azurerm_resource_group.this.name
  location                      = azurerm_resource_group.this.location
  capacity                      = 0
  family                        = "C"
  sku_name                      = "Basic"
  non_ssl_port_enabled          = false
  minimum_tls_version           = "1.2"
  public_network_access_enabled = true
  tags                          = local.tags
}

resource "azurerm_app_configuration" "this" {
  name                = "appcs-${local.base_name}-${random_string.suffix.result}"
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  sku                 = "standard"
  local_auth_enabled  = false
  tags                = local.tags
}

resource "azurerm_role_assignment" "self_appcs_owner" {
  scope                = azurerm_app_configuration.this.id
  role_definition_name = "App Configuration Data Owner"
  principal_id         = data.azurerm_client_config.current.object_id
}

resource "azurerm_app_configuration_key" "greeting" {
  configuration_store_id = azurerm_app_configuration.this.id
  key                    = "app:greeting"
  value                  = "hello"
  depends_on             = [azurerm_role_assignment.self_appcs_owner]
}

resource "azurerm_app_configuration_feature" "beta" {
  configuration_store_id = azurerm_app_configuration.this.id
  name                   = "Beta"
  enabled                = true
  description            = "Enable beta features."
  depends_on             = [azurerm_role_assignment.self_appcs_owner]
}
