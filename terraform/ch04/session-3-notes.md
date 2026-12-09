# Session 3

## State Management

### What is a Terraform State

**terraform.tfstate**
- A json file mapping your config to real-world resources IDs
- Without it, Terraform can't tell "doesn't exist yet" from "already exists"
- Created automatically the first time you run `terraform apply`

**Key idea: your .tf files describe desired state. The state file records actual state. Terraform plan is just a diff between the two - no state file, no diff, no idea what already exists.**

### Why Local State Breaks Down
- No Sharing: Lives only on your machine - teammates can't see or use it
- No Backup: Laptop dies or disk fails -> Terraform's memory is gone
- No locking: Two peaple running `terraform apply` at the same time can corrupt the state file
- No audit trail: no history of who changed what, or when

### Remote Backends
**The azurerm backend:**
- State lives in an Azure Storage Account blob container, not on disk
- Shared by the whole team - everybone plans/applies against the same state
- Locking via blob leases - a second concurrent apply is blocked, not corrupting
- Encrypted at rest, versioned if you enable blob versioning

**Note:** *Terraform Cloud / HCP Terraform is a managed alternative to hosting your own backend - worth knowing exists, not covered hands-on today*

### Workspaces &  State Commands
*workspaces (brief)*
Multiple named state files from one config - e.g. dev/test/prod. One config, several isolated states. We'll go deep on this in a later env session
```shell
terraform workspace new dev
terraform workspace select dev
terraform workspace list
```

**terraform state commands**
`state list` - list all resources in the state file
`state show <resource>` - show details of a resource in the state file
`state mv` - move a resource in the state file (e.g. if you rename it in your config)
`state rm` - remove a resource from the state file (e.g. if you delete it in your config)
`import` - import an existing resource into the state file (e.g. if you created it outside of Terraform)

### Live Demo
`az group create --name rg-tfstate --location eastus`
`az storage account create --name sttfstategenc01 --resource-group rg-tfstate --sku Standard_LRS --encryption-services blob --location eastus`
`az storage container create --name tfstate --account-name sttfstategenc01`

`terraform force-unlock <LOCK_ID>` - unlock a state file if a previous apply was interrupted and left it locked

`terraform state mv azurerm_network_security_group.web_nsg azurerm_network_security_group.nsg` - move a resource in the state file (e.g. if you rename it in your config)

`terraform state rm azurerm_network_security_group.nsg` - remove a resource from the state file (e.g. if you delete it in your config)

`az network nsg show --name nsg-session2 --resource-group rg-tf-session2 --query id -o tsv`

`terraform import azurerm_network_security_group.nsg /subscriptions/b2dfcbbe-4a65-4df1-bf88-4f26777108d1/resourceGroups/rg-tf-session2/providers/Microsoft.Network/networkSecurityGroups/nsg-session2`
