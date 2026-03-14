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
  features {
    
  }
}

variable "environment" {
    type = string
    description = "env type" #optional
    default = "staging"
  
}
#local variable (does not change often)
locals {
    common_tags = {
        environment = "dev"
        lob = "banking"
        stage="alpha"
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
    environment = var.environment #call the environment variable
    #environment = local.common_tags.environment ///#this if we want to use locals
  }
}

#affichage
output "storage_account_name" {
    value = azurerm_storage_account.example.name
}
