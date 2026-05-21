terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "~> 3.110" }
  }

  # Fill in from bootstrap output, or pass with -backend-config at init time.
  backend "azurerm" {
    # resource_group_name  = "..."
    # storage_account_name = "..."
    # container_name       = "tfstate"
    # key                  = "tfws/dev.tfstate"
    use_azuread_auth = true
  }
}

provider "azurerm" {
  features {}
}
