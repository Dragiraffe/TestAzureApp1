terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.54.0"
    }

    /*azapi = {
      source  = "azure/azapi"
      version = ">=2.1.0"
    }*/

    random = {
      source  = "hashicorp/random"
      version = "3.5.1"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "22f870d2-b51c-4131-99fd-4c9a31634b30"
}

#Note: Added subscriptionID to avoid any previous issues observed with the environment setup