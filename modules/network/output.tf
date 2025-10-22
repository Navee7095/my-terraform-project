output "app_subnets" { value = azurerm_subnet.app_subnets[*].id }
output "db_subnets" { value = azurerm_subnet.db_subnets[*].id }
