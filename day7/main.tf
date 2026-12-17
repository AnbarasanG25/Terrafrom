variable "prefix" {
    default = "day7"
    type = string
  
}

resource "azurerm_resource_group" "rg" {
    name = "${var.prefix}-rg"
    location = "central india"
   
}

resource "azurerm_service_plan" "asp" {
  name                = "${var.prefix}-asp"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  os_type             = "Windows"
  sku_name            = "S1"
}

resource "azurerm_windows_web_app" "as" {
  name                = "${var.prefix}-webapp"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  service_plan_id     = azurerm_service_plan.asp.id

  site_config {}
}

resource "azurerm_windows_web_app_slot" "slot" {
  name           = "${var.prefix}-staging"
  app_service_id = azurerm_windows_web_app.as.id

  site_config {}
}