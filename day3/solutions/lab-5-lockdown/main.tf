# Drop-in replacements / patches for resources from Lab 3.
# In a real codebase you would edit those files directly; this file is for reference.

# Key Vault: disable public network access
# Replace the resource from Lab 3 with:
/*
resource "azurerm_key_vault" "app" {
  # ... same as before ...
  public_network_access_enabled = false
  network_acls {
    default_action = "Deny"
    bypass         = "AzureServices"
  }
}
*/

# Storage Account: disable public + add ACL
/*
resource "azurerm_storage_account" "this" {
  # ... same as before ...
  public_network_access_enabled = false
  network_rules {
    default_action = "Deny"
    bypass         = ["AzureServices"]
  }
}
*/

# Cosmos: disable public + restrict to VNet
/*
resource "azurerm_cosmosdb_account" "this" {
  # ... same as before ...
  public_network_access_enabled        = false
  is_virtual_network_filter_enabled    = true
  ip_range_filter                      = ""
}
*/

# A small "I'm in the VNet" tester VM is overkill for the workshop; use
# Azure Cloud Shell's portal-integrated mode, an existing jump host,
# or Bastion to verify private resolution.
