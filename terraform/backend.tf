terraform {
  backend "azurerm" {
    resource_group_name  = "NetworkWatcherRG"
    storage_account_name = "ritikk"
    container_name       = "bank-container"
    key                  = "banking-system/terraform.tfstate"
  }
}
