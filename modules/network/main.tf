resource "azurerm_virtual_network" "app_vnet" {
  name                = "app-vnet"
  address_space       = ["10.0.0.0/24"]
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_subnet" "app_subnets" {
  count                = 2
  name                 = "app-subnet-0${count.index + 1}"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.app_vnet.name
  address_prefixes     = ["10.0.0.${count.index * 128}/25"]
}

resource "azurerm_virtual_network" "db_vnet" {
  name                = "db-vnet"
  address_space       = ["10.1.0.0/24"]
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_subnet" "db_subnets" {
  count                = 2
  name                 = "db-subnet-0${count.index + 1}"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.db_vnet.name
  address_prefixes     = ["10.1.0.${count.index * 128}/25"]
}

resource "azurerm_virtual_network_peering" "app_to_db" {
  name                      = "app-to-db"
  resource_group_name       = var.resource_group_name
  virtual_network_name      = azurerm_virtual_network.app_vnet.name
  remote_virtual_network_id = azurerm_virtual_network.db_vnet.id
  allow_virtual_network_access = true
}

resource "azurerm_virtual_network_peering" "db_to_app" {
  name                      = "db-to-app"
  resource_group_name       = var.resource_group_name
  virtual_network_name      = azurerm_virtual_network.db_vnet.name
  remote_virtual_network_id = azurerm_virtual_network.app_vnet.id
  allow_virtual_network_access = true
}

output "app_subnets" {
  value = azurerm_subnet.app_subnets[*].id
}

output "db_subnets" {
  value = azurerm_subnet.db_subnets[*].id
}
