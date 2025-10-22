resource "azurerm_network_interface" "app_nic" {
  name                = "app-nic"
  location            = var.location
  resource_group_name = var.resource_group_name
  ip_configuration {
    name                          = "app-ipconfig"
    subnet_id                     = var.app_subnet_id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "app_vm" {
  name                = "app-vm-01"
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = "Standard_B1s"
  admin_username      = var.admin_username
  disable_password_authentication = true
  network_interface_ids = [azurerm_network_interface.app_nic.id]
  admin_ssh_key {
    username   = var.admin_username
    public_key = var.admin_public_key
  }
}

resource "azurerm_network_interface" "db_nic" {
  name                = "sql-nic"
  location            = var.location
  resource_group_name = var.resource_group_name
  ip_configuration {
    name                          = "sql-ipconfig"
    subnet_id                     = var.db_subnet_id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "sql_vm" {
  name                = "sql-vm-01"
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = "Standard_B2ms"
  admin_username      = var.admin_username
  disable_password_authentication = true
  network_interface_ids = [azurerm_network_interface.db_nic.id]
  admin_ssh_key {
    username   = var.admin_username
    public_key = var.admin_public_key
  }
  custom_data = filebase64("${path.module}/cloud-init/sql-cloud-init.tpl")
}

output "app_vm_private_ip" { value = azurerm_network_interface.app_nic.private_ip_address }
output "db_vm_private_ip" { value = azurerm_network_interface.db_nic.private_ip_address }
output "app_vm_id"        { value = azurerm_linux_virtual_machine.app_vm.id }
output "db_vm_id"         { value = azurerm_linux_virtual_machine.sql_vm.id }
