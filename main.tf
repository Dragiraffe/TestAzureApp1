#Steps to define - create files for them

#Provider setup - terraform

#Generate resource group

resource "azurerm_resource_group" "adritest" {
  name     = "AdriTestAzureApp"
  location = "westus2"
  timeouts {
    create = "2h"
    delete = "2h"
  }
}

#Generate VNET and subnet - network

#Generate NSG for subnet - network

#Generate App Service (Container) - application

#Apply VNET Integration (SWIFT) - application

#Setup Diag logging in Log Analytics- monitoring

