resource "azurerm_resource_group" "rg" {
  name     = "banking-app-rg"
  location = "centralindia"
}

resource "azurerm_mysql_flexible_server" "db" {
  name                   = "banking-app-mysql-ci"
  resource_group_name    = azurerm_resource_group.rg.name
  location               = azurerm_resource_group.rg.location

  administrator_login    = var.db_name
  administrator_password = var.db_password

  sku_name = "B_Standard_B1s"
  version  = "8.0.21"

  storage {
    size_gb = 20
  }
}
