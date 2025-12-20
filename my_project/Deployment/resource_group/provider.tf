terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.56.0"
    }
  }
}

// provider "azurerm" {
//   features {}
//   subscription_id = "b4461466-1e6b-4be2-bb70-1e96a72a41c8"
// }
  backend "azurerm" {
    resource_group_name  = "Bestel"
    storage_account_name = "bestelbackend"
    container_name       = "bestelbackend
    key                 = "basic.tfstate
    subscription_id     = "b4461466-1e6b-4be2-bb70-1e96a72a41c8"
    tenant_id           = "5c09c46b-8034-4002-8418-77ce48be97db"
    client_id           = "663f80d2-4139-4f6e-b99c-bba6ceb987b7"
    client_secret       = "iaK8Q~hFK5Z.vhZt2wsMLiauK8otQfggQRZHCc1t"
    use_azuread_auth    = true
  }
}

provider "azurerm" {
  features {}
  subscription_id = "b4461466-1e6b-4be2-bb70-1e96a72a41c8"
  tenant_id       = "5c09c46b-8034-4002-8418-77ce48be97db"
  client_id       = "663f80d2-4139-4f6e-b99c-bba6ceb987b7"
  client_secret   = "iaK8Q~hFK5Z.vhZt2wsMLiauK8otQfggQRZHCc1t"
  skip_provider_registration = true
}