resource "azurerm_public_ip" "vm_ip" {
  count               = 1
  name                = "banking-project"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.rg.name
  allocation_method   = "Static"
  sku               = "Standard"
}

resource "azurerm_network_interface" "nic" {
  count               = 1
  name                = "nic-${count.index}"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.rg.name

  ip_configuration {
    name                          = "ipconfig"
    subnet_id                     = azurerm_subnet.public[count.index].id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.vm_ip[count.index].id
  }
}

resource "azurerm_linux_virtual_machine" "vm" {
  count               = 1
  name                = "banking-application"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.rg.name

  size           = "Standard_B1ms"
  admin_username = var.admin_username
  admin_password = var.admin_password

  disable_password_authentication = false
  network_interface_ids = [
    azurerm_network_interface.nic[0].id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
