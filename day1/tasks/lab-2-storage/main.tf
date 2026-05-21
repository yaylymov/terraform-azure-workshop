# TODO:
# 1. Re-create the RG from Lab 1 (or copy locals/RG block).
# 2. Add a random_string with length=4, special=false, upper=false.
# 3. Add azurerm_storage_account "this":
#      name                            = "st${var.workload}${var.env}${random_string.suffix.result}"
#      resource_group_name             = azurerm_resource_group.this.name
#      location                        = azurerm_resource_group.this.location
#      account_tier                    = "Standard"
#      account_replication_type        = "LRS"
#      min_tls_version                 = "TLS1_2"
#      allow_nested_items_to_be_public = false
#      tags                            = local.tags
