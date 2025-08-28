resource "random_string" "resource_code" {
  length  = 5
  special = false
  upper   = false
}

resource "azurerm_resource_group" "rg-terraform-backend" {
  name     = "rg-terraform-backend"
  location = var.location
}

resource "azurerm_storage_account" "st-terraform-backend" {
  name                     = "tfstate${random_string.resource_code.result}"
  resource_group_name      = azurerm_resource_group.rg-terraform-backend.name
  location                 = azurerm_resource_group.rg-terraform-backend.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  allow_nested_items_to_be_public = false
}

resource "azurerm_storage_container" "tfstate" {
  name                  = "tfstate"
  storage_account_id    = azurerm_storage_account.st-terraform-backend.id
  container_access_type = "private"
}