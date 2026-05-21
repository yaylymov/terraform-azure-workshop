output "resource_group_name" { value = azurerm_resource_group.this.name }
output "resource_group_location" { value = azurerm_resource_group.this.location }
output "vnet_id" { value = azurerm_virtual_network.this.id }
output "vnet_name" { value = azurerm_virtual_network.this.name }
output "subnet_ids" {
  value = { for k, s in azurerm_subnet.this : k => s.id }
}
output "law_id" { value = azurerm_log_analytics_workspace.this.id }
output "app_insights_connection_string" {
  value     = azurerm_application_insights.this.connection_string
  sensitive = true
}
output "platform_kv_id" { value = azurerm_key_vault.platform.id }
output "platform_kv_uri" { value = azurerm_key_vault.platform.vault_uri }
output "storage_account_name" { value = azurerm_storage_account.this.name }
output "tags" { value = local.tags }
output "env" { value = var.env }
output "location" { value = var.location }
