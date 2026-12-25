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

module "network" {
  source              = "./modules/network"
  resource_group_name = "rg-tf-session4"
  location            = "eastus"
  vnet_address_space  = ["10.0.0.0/16"]
  subnet_prefix       = "10.0.1.0/24"
  security_rules = {
    AllowSSH   = { priority = 1001, port = "22" }
    AllowHTTP  = { priority = 1002, port = "80" }
    AllowHTTPS = { priority = 1003, port = "443" }
  }
}

variable "networks" {
  type = map(object({
    address_space = string, subnet = string
  }))
  default = {
    dev = {
      address_space = "10.10.0.0/16"
      subnet        = "10.10.1.0/24"
    }
    test = {
      address_space = "10.20.0.0/16"
      subnet        = "10.20.1.0/24"
    }
    prod = {
      address_space = "10.30.0.0/16"
      subnet        = "10.30.1.0/24"
    }
  }
}

module "env_network" {
  for_each = var.networks
  source = "./modules/network"
  resource_group_name = "rg-tf-${each.key}"
  location = "eastus"
  vnet_address_space = [each.value.address_space]
  subnet_prefix = each.value.subnet
  security_rules = {
    AllowSSH = {
      priority = 1001,
      port = 22
    }
  }
}