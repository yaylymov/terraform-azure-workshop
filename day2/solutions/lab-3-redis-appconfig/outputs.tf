output "redis_hostname" { value = azurerm_redis_cache.this.hostname }
output "app_config_endpoint" { value = azurerm_app_configuration.this.endpoint }
