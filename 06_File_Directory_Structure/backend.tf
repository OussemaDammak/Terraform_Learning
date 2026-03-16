terraform {
  backend "azurerm" {
      resource_group_name  = "tfstate04"
      storage_account_name = "d0412429"
      container_name       = "tfstate"
      key                  = "dev.terraform.tfstate"
  }
}