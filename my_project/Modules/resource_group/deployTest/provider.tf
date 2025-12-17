terraform {
  required_version = ">= 1.2.2"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>4.37.0"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~>3.4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~>3.7.2"
    }
  }

  backend "azurerm" {}

}

provider "azurerm" {
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
    key_vault {
      recover_soft_deleted_certificates = true
      recover_soft_deleted_keys         = true
      recover_soft_deleted_key_vaults = true
      recover_soft_deleted_secrets = true
    }
  }
  storage_use_azuread = true
}
