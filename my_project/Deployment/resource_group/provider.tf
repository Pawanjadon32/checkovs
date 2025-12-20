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
    tenant_id           = "__backend_tenant_id__"
    client_id           = "__backend_client_id__"
    client_secret       = "__backend_client_secret__"
    use_azuread_auth    = true
  }
}

provider "azurerm" {
  features {}
  subscription_id = "b4461466-1e6b-4be2-bb70-1e96a72a41c8"
  tenant_id       = "__tenant_id__"
  client_id       = "__client_id__"
  client_secret   = "__client_secret__"
  skip_provider_registration = true
}