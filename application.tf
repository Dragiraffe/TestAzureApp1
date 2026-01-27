#Generate App Service  - Linux Web App
resource "azurerm_service_plan" "adritest" {
  name                = "adritest-service-plan"
  resource_group_name = azurerm_resource_group.adritest.name
  location            = azurerm_resource_group.adritest.location
  os_type             = "Linux"
  sku_name            = "P1v2"
}

resource "azurerm_linux_web_app" "adritest" {
  name                = "adritest-web-app"
  resource_group_name = azurerm_resource_group.adritest.name
  location            = azurerm_service_plan.adritest.location
  service_plan_id     = azurerm_service_plan.adritest.id

  https_only = true
  site_config {
    application_stack {
      docker_image_name   = "testcontainers/helloworld:latest"
      docker_registry_url = "https://hub.docker.com/"
    }

    always_on = true

  }

  app_settings = {
    WEBSITES_PORT = "8080"
  }
  
  logs {
    application_logs {
      file_system_level = "Verbose"  
    }
  }

}

#Apply VNET Integration (SWIFT)

resource "azurerm_app_service_plan" "adritest" {
  name                = "adritest-app-service-plan"
  location            = azurerm_resource_group.adritest.location
  resource_group_name = azurerm_resource_group.adritest.name

  sku {
    tier = "Standard"
    size = "S1"
  }
}

resource "azurerm_app_service" "adritest" {
  name                = "adritest-app-service"
  location            = azurerm_resource_group.adritest.location
  resource_group_name = azurerm_resource_group.adritest.name
  app_service_plan_id = azurerm_app_service_plan.adritest.id
}

resource "azurerm_app_service_virtual_network_swift_connection" "adritest" {
  app_service_id = azurerm_app_service.adritest.id
  subnet_id      = azurerm_subnet.adritest.id
}
