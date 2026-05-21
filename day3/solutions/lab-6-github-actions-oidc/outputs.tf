output "client_id" {
  value       = azuread_application.ci.client_id
  description = "Set this as the AZURE_CLIENT_ID repo variable in GitHub."
}

output "tenant_id" {
  value       = data.azurerm_subscription.current.tenant_id
  description = "Set this as the AZURE_TENANT_ID repo variable in GitHub."
}

output "subscription_id" {
  value       = data.azurerm_subscription.current.subscription_id
  description = "Set this as the AZURE_SUBSCRIPTION_ID repo variable in GitHub."
}
