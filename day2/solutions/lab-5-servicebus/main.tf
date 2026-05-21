resource "random_string" "suffix" {
  length  = 4
  special = false
  upper   = false
}

resource "azurerm_resource_group" "this" {
  name     = "rg-${local.base_name}-sb"
  location = var.location
  tags     = local.tags
}

resource "azurerm_servicebus_namespace" "this" {
  name                = "sbns-${local.base_name}-${random_string.suffix.result}"
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  sku                 = "Standard"
  tags                = local.tags
}

resource "azurerm_servicebus_queue" "orders" {
  name                                 = "orders"
  namespace_id                         = azurerm_servicebus_namespace.this.id
  max_delivery_count                   = 10
  dead_lettering_on_message_expiration = true
}

resource "azurerm_servicebus_topic" "events" {
  name         = "events"
  namespace_id = azurerm_servicebus_namespace.this.id
}

resource "azurerm_servicebus_subscription" "this" {
  for_each = {
    audit   = { max_delivery_count = 10 }
    billing = { max_delivery_count = 5 }
  }
  name               = each.key
  topic_id           = azurerm_servicebus_topic.events.id
  max_delivery_count = each.value.max_delivery_count
}
