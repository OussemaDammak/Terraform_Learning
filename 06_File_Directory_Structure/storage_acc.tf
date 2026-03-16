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

