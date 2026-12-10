terraform{
    required_providers {
      azurerm={
        source = "hashicorp/azurerm"
        version = "~> 4.8.0"
      }
    }

    backend "azurerm" {
    resource_group_name  = "tfstate-day21"  # Can be passed via `-backend-config=`"resource_group_name=<resource group name>"` in the `init` command.
    storage_account_name = "day124"                      # Can be passed via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
    container_name       = "tfstate"                       # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
    key                  = "dev.terraform.tfstate"        # Can be passed via `-backend-config=`"key=<blob key name>"` in the `init` command.
  }
  required_version = ">=1.17.2"
}

provider "azurerm" {
    subscription_id = "6ca6cbbe-942a-4c3a-8ea2-06c11e8177f4"
    features {
      
    }
}

 variable "environment" {
    type = string
    description = "the env type"
    default = "staging"
   
 }

resource "azurerm_resource_group" "anbu123" {
  name     = "example-resources"
  location = "west europe"
}

resource "azurerm_storage_account" "anbu" {
 
  name                     = "techtutorial101"
  resource_group_name      = azurerm_resource_group.anbu123.name
  location                 = azurerm_resource_group.anbu123.location # implicit dependency
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = var.environment
  }

  
}

output "storage_account_name" {
    value = "azurerm_storage_account.anbu.name"
  
}