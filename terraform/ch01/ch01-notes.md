# Terraform Basics & Workflow

## The Local Workflow Inserts a Review Point Before Change
Write -> fmt (format) -> init -> validate -> plan -> Review -> **apply**

## Command Breakdown - Prepare
```
terrafrom fmt
// rewrites our .tf to a consistent style - spacing, alignment, indentation. Doesn't change behavior, only appearance
```

```
terraform init
// download the providers your config needs (eg. azurerm) and sets up the local working directory. Run once per projectd, and again whenever providers or backends change
```

```
terraform validate
// checks your configuration is syntatically valid and internally consistent - correct HCL, required arguments present, types line up. Doesn't talk to Azure at all
```

```
terraform plan
// compares your code (desired state) against what Terraform believes (state) and sows exactly what would change. This is a dry run - nothing is created, changed, or destroyed yet.
```

```
terraform apply
// shows the same plan one more time, asks for a typed 'yes' confirmation, then executes it - creating, updating, or destroying real resources to match your code
```

```
terraform destroy
// tears down every resource Terraform currently manages in this configuration. It's apply's mirror image - same confirmation flow, oppsite direction. Irreversible against real infrastructure - use deliberately, never out of habit.
```

## Reading a Plan's output
- *'+'* create: resource will be created - doesn't exist yet
- *'~'* update in place: resouce exiss and stays but some attributes change
- *'-/+'* replace: resource must be destroyed and recreated - some change forces this
- *'-'* destroy: resource will be removed entirely
- *'<='* read: a data source is being read (no infra change)

## Resource Addressing
*main.tf*
```
resource "azurerm_resource_group" "rg" {
    name = "rg-tf-session2"
    location = "West Europe"
}
```
- azurerm_resource_group: fixed by the provider - tells terraform which kind of object and api to use, you never nevent these
- "rg": your own name for this block, used only inside Terraform - e.g. azurerm_resource_group.rg. Never seen in Azure
- "rg-tf-session2": the name attribute - what actually gets created in Azure and shows up in the Portal