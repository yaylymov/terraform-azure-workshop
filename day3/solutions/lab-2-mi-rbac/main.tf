data "azurerm_client_config" "current" {}

resource "random_string" "suffix" {
  length  = 4
  special = false
  upper   = false
}

resource "azurerm_resource_group" "this" {
  name     = "rg-${local.base_name}-mi"
  location = var.location
  tags     = local.tags
}

# --- pretend "from Lab 1": UAMI + Function (shortened for clarity) ---
resource "azurerm_user_assigned_identity" "func" {
  name                = "id-func-${local.base_name}"
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
}

# --- Key Vault + secret + RBAC for the MI ---
resource "azurerm_key_vault" "app" {
  name                       = "kv-${var.workload}${var.env}${random_string.suffix.result}"
  resource_group_name        = azurerm_resource_group.this.name
  location                   = azurerm_resource_group.this.location
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = "standard"
  enable_rbac_authorization  = true
  purge_protection_enabled   = true
  soft_delete_retention_days = 7
  tags                       = local.tags
}

resource "azurerm_role_assignment" "self_kv_admin" {
  scope                = azurerm_key_vault.app.id
  role_definition_name = "Key Vault Administrator"
  principal_id         = data.azurerm_client_config.current.object_id
}

resource "azurerm_key_vault_secret" "api_key" {
  name         = "some-api-key"
  value        = "demo-value-rotate-me"
  key_vault_id = azurerm_key_vault.app.id
  depends_on   = [azurerm_role_assignment.self_kv_admin]
}

resource "azurerm_role_assignment" "func_kv_secrets_user" {
  scope                = azurerm_key_vault.app.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.func.principal_id
}

# --- Service Bus + RBAC for the MI ---
resource "azurerm_servicebus_namespace" "this" {
  name                = "sbns-${local.base_name}-${random_string.suffix.result}"
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  sku                 = "Standard"
  tags                = local.tags
}

resource "azurerm_servicebus_queue" "orders" {
  name         = "orders"
  namespace_id = azurerm_servicebus_namespace.this.id
}

resource "azurerm_role_assignment" "func_sb_sender" {
  scope                = azurerm_servicebus_queue.orders.id
  role_definition_name = "Azure Service Bus Data Sender"
  principal_id         = azurerm_user_assigned_identity.func.principal_id
}

# In the real Function App (from Lab 1), wire these in app_settings:
#   "SOME_API_KEY" = "@Microsoft.KeyVault(SecretUri=${azurerm_key_vault_secret.api_key.id})"
#   "SERVICE_BUS_FQDN" = azurerm_servicebus_namespace.this.endpoint
