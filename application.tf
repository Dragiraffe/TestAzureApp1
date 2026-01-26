#Generate App Service (Container)

resource "azurerm_container_group" "adritest" {
  name                = "adritest-continst"
  location            = azurerm_resource_group.adritest.location
  resource_group_name = azurerm_resource_group.adritest.name
  ip_address_type     = "Public"
  /*dns_name_label      = "aci-label"*/
  os_type = "Linux"

  container {
    name   = "hello-world"
    image  = "testcontainers/helloworld:latest"
    cpu    = 0.5
    memory = 1.5

    ports {
      port     = 8080
      protocol = "TCP"
    }

  }

  exposed_port {
    port     = 8080
    protocol = "TCP"
  }

  tags = {
    environment = "Test"
  }

  timeouts {
    create = "2h"
    delete = "2h"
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
