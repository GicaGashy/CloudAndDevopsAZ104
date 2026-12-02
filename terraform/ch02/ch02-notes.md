##  Building Blocks

**Providers & Resources**
- provider block = which cloud + auth context
- resourece "TYPE" "NAME" {} = the thing being created
- resource addressing, e.g. azurerm_resource_group.rg

## Implicit vs Explicit Dependencies

- Implicit (preferred): Referncing another resource's attribute automatically builds the dependency graph


```
resource "azurerm_resource_group" "rg" {
  name     = "example-rg"
  location = "West Europe"
}

resource "azurerm_storage_account" "example" {
  name                     = "examplestorageacct"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}
```

- Explicit: use sparingly: depends_on only when there's no attribute reference to infer the order from

```
resource "azurerm_resource_group" "rg" {
  name     = "example-rg"
  location = "West Europe"
}

resource "azurerm_storage_account" "example" {
  name                     = "examplestorageacct"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  # Explicit dependency: use when no resource attribute reference implies the required order.
  depends_on = [azurerm_resource_group.rg]
}
```

## Variables

```
variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
  default     = "example-rg"
}

variable "vnet_address_space" {
    type = list(string)
    default = ["10.0.0.0/16"]
}

```

Variable types:
- string
- number
- bool
- list
- map
- Structured values: .tfvars files
- CLI flag or env var override: -var / TF_VAR_*


## Outputs & Locals
- Outputs: expose values for humans, scripts or other Terraform configs consume
```
output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}
```
- locals: computed or derived values used to avoid repetition - not user0facing inputs
```
locals {
  env_prefix = "session2"
}
```

## Data Sources
- Read-only lookups of infrastructure that already exists
- Contrast with resource blocks, which create and manage infrastructure
- Common use: referencing a shared resource group, existing VNet, or Key Vault Secret

```
data "azurerm_resource_group" "existing" {
    name = "rg-shared-network"
}

```

**resource vs. data**
resource = "I own this, create/change/destroy it."
data = "I just need to look it up, someone else owns this"
