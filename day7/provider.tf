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
  subscription_id                 = "fc2edf11-2853-4e4c-ac32-50bbf1e890ec"
  resource_provider_registrations = "none"
}