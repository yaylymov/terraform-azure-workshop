output "function_hostname" { value = azurerm_linux_function_app.this.default_hostname }
output "uami_principal_id" { value = azurerm_user_assigned_identity.func.principal_id }
output "uami_client_id" { value = azurerm_user_assigned_identity.func.client_id }
