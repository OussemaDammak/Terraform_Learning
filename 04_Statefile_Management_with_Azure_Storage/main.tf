terraform {
  required_providers {
    azurerm={
        source = "hashicorp/azurerm"
        version = "~> 4.8.0"
    }
  }
  required_version = ">=1.9.0"

  backend "azurerm" {
      resource_group_name  = "tfstate04"
      storage_account_name = "d0416903"
      container_name       = "tfstate"
      key                  = "dev.terraform.tfstate"
  }
}

   

provider "azurerm" {
  features {
    
  }
}

resource "azurerm_resource_group" "example" {
  name     = "example-resources"
  location = "francecentral"
}


#if we to delete the storage account, we remove below and do plan and apply
resource "azurerm_storage_account" "example" {
#depends_on = [ azurerm_resource_group.example ] #explicit dependency
  name                     = "oussema101"
  resource_group_name      = azurerm_resource_group.example.name
  location                 = azurerm_resource_group.example.location #implicit dependency
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = "staging"
  }
}

