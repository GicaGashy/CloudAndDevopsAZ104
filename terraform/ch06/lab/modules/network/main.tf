resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
  # lifecycle {
  #   prevent_destroy = true
  # }
}

resource "azurerm_virtual_network" "vnet" {
  name                = "vnet-session2"
  address_space       = var.vnet_address_space
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

resource "azurerm_subnet" "subnet" {
  name                 = "subnet-session2"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [var.subnet_prefix]
}

resource "azurerm_network_security_group" "nsg" {
  name                = "nsg-session2"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  // allow ssh rule
  dynamic "security_rule" {
    for_each = var.security_rules
    content {
      name                       = security_rule.key
      priority                   = security_rule.value.priority
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = security_rule.value.port
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }
}


resource "azurerm_subnet_network_security_group_association" "nsg_assoc" {
  # subnet_id                 = azurerm_subnet.subnet.id
  # network_security_group_id = azurerm_network_security_group.nsg.id
  # subnet_id                 = azurerm_subnet.subnet.id
  # network_security_group_id = azurerm_network_security_group.nsg.id
  subnet_id                 = azurerm_subnet.subnet.id
  network_security_group_id = azurerm_network_security_group.nsg.id
}
