terraform {
  

  required_providers {
    azurerm={
        source = "hashicorp/azurerm"
        version = "~> 4.8.0"
    }
  }
  required_version = ">=1.9.0"

  
}

provider "azurerm" {
    subscription_id = "c55e97e0-0c0f-40c4-8b0e-94307dd6cae8"
  features {
    
  }
}
