resource "azurerm_log_analytics_workspace" "log" {
  name                = "log-ws"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_monitor_diagnostic_setting" "app_diag" {
  name                       = "app-vm-diag"
  target_resource_id         = var.app_vm_id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.log.id
}

resource "azurerm_monitor_diagnostic_setting" "db_diag" {
  name                       = "db-vm-diag"
  target_resource_id         = var.db_vm_id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.log.id
}
