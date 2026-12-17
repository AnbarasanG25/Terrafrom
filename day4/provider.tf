terraform{
    required_providers {
      azurerm={
        source = "hashicorp/azurerm"
        version = "~> 4.8.0"
      }
    }

    
  required_version = ">=1.17.2"
}

provider "azurerm" {
    subscription_id = "6ca6cbbe-942a-4c3a-8ea2-06c11e8177f4"
  features {
      
    }
}