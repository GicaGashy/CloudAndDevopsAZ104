terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg" {
  name     = "rg-tf-session1-demo1"
  location = "eastus"
}

resource "azurerm_resource_group" "zhk" {
  name     = "rg-zhk-demo1"
  location = azurerm_resource_group.rg.location
}
// XLab-zHm-302@xtremelabs.us
// d*$LF*cL
