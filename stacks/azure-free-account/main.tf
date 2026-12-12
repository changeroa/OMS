provider "azurerm" {
  subscription_id                 = var.subscription_id
  resource_provider_registrations = "none"
  features {}
}
resource "azurerm_resource_group" "vm" {
  name     = var.name
  location = var.location
}
resource "azurerm_virtual_network" "vm" {
  name                = var.name
  resource_group_name = azurerm_resource_group.vm.name
  location            = var.location
  address_space       = ["10.87.0.0/16"]
}
resource "azurerm_subnet" "vm" {
  name                            = "private"
  resource_group_name             = azurerm_resource_group.vm.name
  virtual_network_name            = azurerm_virtual_network.vm.name
  address_prefixes                = ["10.87.1.0/24"]
  default_outbound_access_enabled = false
}
resource "azurerm_network_interface" "vm" {
  name                = var.name
  resource_group_name = azurerm_resource_group.vm.name
  location            = var.location
  ip_configuration {
    name                          = "private"
    subnet_id                     = azurerm_subnet.vm.id
    private_ip_address_allocation = "Dynamic"
  }
}
resource "azurerm_linux_virtual_machine" "vm" {
  name                            = var.name
  resource_group_name             = azurerm_resource_group.vm.name
  location                        = var.location
  size                            = "Standard_B1s"
  admin_username                  = "omsadmin"
  disable_password_authentication = true
  network_interface_ids           = [azurerm_network_interface.vm.id]
  admin_ssh_key {
    username   = "omsadmin"
    public_key = var.ssh_public_key
  }
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
    disk_size_gb         = 30
  }
  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
}
output "private_ip" { value = azurerm_network_interface.vm.private_ip_address }
