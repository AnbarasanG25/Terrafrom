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
  features {}
  subscription_id                 = ""
  resource_provider_registrations = "none"
}
