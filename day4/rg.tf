resource "azurerm_resource_group" "anbu123" {
  name     = "${var.environment}-resources"
  location = var.allowed_locations[0]
}

resource "azurerm_storage_account" "example" {
  for_each = var.storage_account_name
  name = each.value
  resource_group_name      = azurerm_resource_group.anbu123.name
  location                 = azurerm_resource_group.anbu123.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = "staging"
  }
}