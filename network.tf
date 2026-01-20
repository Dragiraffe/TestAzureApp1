#Generate VNET and subnet, and NSG for subnet

resource "azurerm_network_security_group" "adritest" {
  name                = "adritest-security-group"
  location            = azurerm_resource_group.adritest.location
  resource_group_name = azurerm_resource_group.adritest.name
}

resource "azurerm_virtual_network" "adritest" {
  name                = "adritest-network"
  location            = azurerm_resource_group.adritest.location
  resource_group_name = azurerm_resource_group.adritest.name
  address_space       = ["10.0.0.0/16"]
  dns_servers         = ["10.0.0.4", "10.0.0.5"]
}
resource "azurerm_subnet" "adritest" {
  name                 = "adritest-subnet"
  resource_group_name  = azurerm_resource_group.adritest.name
  virtual_network_name = azurerm_virtual_network.adritest.name
  address_prefixes     = ["10.0.1.0/24"]

  delegation {
    name = "adritest-delegation"

    service_delegation {
      name    = "Microsoft.Web/serverFarms"
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
    }
  }

}

resource "azurerm_subnet_network_security_group_association" "adritest" {
  subnet_id                 = azurerm_subnet.adritest.id
  network_security_group_id = azurerm_network_security_group.adritest.id
}