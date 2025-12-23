module "resource_group" {
  source   = "../../Module/resource_group"
  name     = var.name
  location = var.location
}

#for checkov testing
// output "resource_group_name" {
//   value = module.resource_group.resource_group_name
// }
// resource "azurerm_storage_account" "bad" {
//   name                     = "badstorage12345"
//   resource_group_name      = azurerm_resource_group.rg.name
//   location                 = azurerm_resource_group.rg.location
//   account_tier             = "Standard"
//   account_replication_type = "LRS"

//   public_network_access_enabled = true
// }
