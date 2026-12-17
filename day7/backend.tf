terraform {
  backend "azurerm" {
    resource_group_name  = "tfstate-07"  
    storage_account_name = "day241536"                      
    container_name       = "tfstate"                     
    key                  = "dev.terraform.tfstate"        
  }
  }