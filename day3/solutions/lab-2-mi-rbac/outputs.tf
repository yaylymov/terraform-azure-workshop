output "kv_uri" { value = azurerm_key_vault.app.vault_uri }
output "kv_reference_setting" {
  value = "@Microsoft.KeyVault(SecretUri=${azurerm_key_vault_secret.api_key.id})"
}
