#Setup Diag logging in Log Analytics - env/infra
resource "random_id" "workspace" {
  keepers = {
    # Generate a new id each time we switch to a new resource group
    group_name = azurerm_resource_group.adritest.name
  }

  byte_length = 8
}

resource "azurerm_log_analytics_workspace" "adritest" {
  name                = "k8s-workspace-${random_id.workspace.hex}"
  location            = azurerm_resource_group.adritest.location
  resource_group_name = azurerm_resource_group.adritest.name
  sku                 = "PerGB2018"
}

resource "azurerm_log_analytics_solution" "adritest" {
  solution_name         = "ContainerInsights"
  location              = azurerm_resource_group.adritest.location
  resource_group_name   = azurerm_resource_group.adritest.name
  workspace_resource_id = azurerm_log_analytics_workspace.adritest.id
  workspace_name        = azurerm_log_analytics_workspace.adritest.name

  plan {
    publisher = "Microsoft"
    product   = "OMSGallery/ContainerInsights"
  }
}

# Diag settings

data "azurerm_monitor_diagnostic_categories" "categories" {
  resource_id = azurerm_app_service.adritest.id
}
resource "azurerm_monitor_diagnostic_setting" "adritest" {
  name                       = "adritest-diag"
  target_resource_id         = azurerm_app_service.adritest.id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.adritest.id

  dynamic "enabled_log" {
    for_each = contains(var.diag_loganalytics_diag_logs, "AllLogs") ? data.azurerm_monitor_diagnostic_categories.categories.log_category_types : var.diag_loganalytics_diag_logs
    content {
      category = enabled_log.value
    }
  }

  dynamic "enabled_metric" {
    for_each = contains(var.diag_loganalytics_metrics, "AllMetrics") ? data.azurerm_monitor_diagnostic_categories.categories.metrics : var.diag_loganalytics_metrics
    content {
      category = enabled_metric.value
    }
  }

  /*  dynamic "enabled_log" {
    for_each = var.logging_categories != null ? var.logging_categories : [
      "AppServiceHTTPLogs",
      "AppServiceConsoleLogs",
      "AppServiceAppLogs"
    ]

    content {
      category = enabled_log.value
    }
  }
  dynamic "enabled_metric" {
    for_each = ["AllMetrics"]

    content {
      category = enabled_metric.value
    }
  }*/
}


