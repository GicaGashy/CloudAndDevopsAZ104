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
}

module "network2" {
  source              = "./modules/network"
  resource_group_name = "test03"
  location            = "eastus"
  vnet_address_space  = ["10.0.0.0/16"]
  subnet_prefix       = "10.0.1.0/24"
}

# resource "azurerm_subnet_network_security_group_association" "nsg_assoc" {
#   # subnet_id                 = azurerm_subnet.subnet.id
#   # network_security_group_id = azurerm_network_security_group.nsg.id
#   subnet_id                 = module.network.subnet_id
#   network_security_group_id = module.network.network_security_group_id
# }