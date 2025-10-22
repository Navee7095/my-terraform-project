resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

module "network" {
  source              = "./modules/network"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
}

module "security" {
  source              = "./modules/security"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  app_subnets         = module.network.app_subnets
  db_subnets          = module.network.db_subnets
}

module "compute" {
  source              = "./modules/compute"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  app_subnet_id       = module.network.app_subnets[0]
  db_subnet_id        = module.network.db_subnets[0]
  admin_username      = var.admin_username
  admin_public_key    = var.admin_public_key
}

module "monitoring" {
  source              = "./modules/monitoring"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  app_vm_id           = module.compute.app_vm_id
  db_vm_id            = module.compute.db_vm_id
}
