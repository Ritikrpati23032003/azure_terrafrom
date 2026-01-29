#---------data-block-resource----------#
data "azurerm_resource_group" "rg" {
  name = "NetworkWatcherRG"
}



resource "azurerm_virtual_network" "vnet" {
  name                = "banking-vnet"
  address_space       = [var.vpc_cidr]
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
}

resource "azurerm_subnet" "public" {
  count                = 2
  name                 = "public-subnet-${count.index}"
  resource_group_name  = data.azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [var.public_subnets[count.index]]
}

# resource "azurerm_subnet" "private" {
#   count                = 2
#   name                 = "private-subnet-${count.index}"
#   resource_group_name  = data.azurerm_resource_group.rg.name
#   virtual_network_name = azurerm_virtual_network.vnet.name
#   address_prefixes     = [var.private_subnets[count.index]]
# }


# resource "azurerm_public_ip" "nat_ip" {
#   name                = "nat-ip"
#   location            = var.location
#   resource_group_name = data.azurerm_resource_group.rg.name
#   allocation_method   = "Static"
#   sku                 = "Standard"
# }

# resource "azurerm_nat_gateway" "nat" {
#   name                = "nat-gateway"
#   location            = var.location
#   resource_group_name = data.azurerm_resource_group.rg.name
#   sku_name            = "Standard"
# }

# resource "azurerm_nat_gateway_public_ip_association" "nat_ip_assoc" {
#   nat_gateway_id       = azurerm_nat_gateway.nat.id
#   public_ip_address_id = azurerm_public_ip.nat_ip.id
# }

# resource "azurerm_subnet_nat_gateway_association" "private_nat" {
#   count          = 2
#   subnet_id      = azurerm_subnet.private[count.index].id
#   nat_gateway_id = azurerm_nat_gateway.nat.id
# }


resource "azurerm_network_security_group" "all_open" {
  name                = "all-open-nsg"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.rg.name

  security_rule {
    name                       = "allow-all"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "mysql-3306"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "3306"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "public_nsg" {
  count                     = 2
  subnet_id                 = azurerm_subnet.public[count.index].id
  network_security_group_id = azurerm_network_security_group.all_open.id
}
