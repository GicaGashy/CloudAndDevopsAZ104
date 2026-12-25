# Modules

## Why Modules
**Without Modules**
- Need the same RG/VNET/SUBNET/NSG pattern for a second projecxt? Copy-paste all four resource blocks.
- Find a bug or improve the pattern? Fix it in every copy, by hand, and hope you didn't miss one.
- No enforced consistency - every copy can silently drift from the others over time.

**With Modules**
- Write the pattern once, as a module with inputs for waht varies (names, address spaces).
- Call it as many times as you need - each call is 10 lines, not 4 full resource blocks
- Fix or improve the module once - every caller benefits immediately on their next apply.

## Module Anatomy

**Root module vs child module**
```
tf-project/
|- main.tf <- root module
|- variables.tf
|- outputs.tf
|- terraform.tfvars
|- modules/
    |_netowrk/ <- child module
        |- main.tf
        |- variables.tf
        |- outputs.tf

```
- Root module - the config you run terraform apply from directly
- child module - a folter of .tf files called By the root (or by another module)
- A m odule has exactly the same building blcoks you already know: resources, variables, outputs, locals 
- Its variables.tf defines its INPUTS; its outputs.tf defines what it HANDS BACK to whoever calls it

## Calling a Module
**The module block**

```hcp
# in the root module's main.tf:
module "network" {
    source = "./modules/network"

    resource_group_name = "rg-tf-session4"
    location = "West Europe"
    vnet_address_space = ["..."]
    submnet_prefix = ["..."]
}

# reading and output back from the module:
output "vnet_id" {
    value = mdoule.network.nvet_id
}
```

**Reading the syntax**

## Module Sources
**Local path**
Code lives in your own repo. What we use today - simplest to itera on:
```
source = "./modules/network"
```

**Terraform Registry**
Public, versioned, community/vendor-maintained modules - registry.terraform.io
```
source = "Azure/network/azurerm"
version = "~> 5.0"
```

**Git repository**
Your own or a third-party module hosted in version control directly
```
source = "git::https://.../repo.git"
```

## live demo