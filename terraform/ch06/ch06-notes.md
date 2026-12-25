# Session 5 - Loops, Conditionals & Dynamic Config

## count vs for_each

Two ways to create many things from one block

```hcl

#count - by number
resource "azurerm_subnet" "s" {
    count = 3
    name = "subnet-${count.index}"
}
# addresses: s[0], s[1], s[2]
```

```hcl
# for_each - by key
resource "azurerm_subnet" "s" {
    for_each = var.subnets
    name = each.key
}

# addresses: s["subnet1"], s["subnet2"], s["subnet3"]

```

**The critical difference - why for_each is usually safer**
**count** addresses resources by POSITION. Remove the middle item from a list of 3 and everything after it shifts down - Terraform sees that as destroying and recreating resources that didn't acctaully change.

**for_each** addresses by KEY. Remove one map entry and only that resoruce is destroyed, the others are untouched, because their keys never moved

## Conditionals

**1. conditional expressions** - pick a value

```hcl
size = var.environment == "prod" ? "Standard_DS3_v2" : "Standard_B2s"

```

**2. conditinal resources - create it, or don't**

```hcl
resource "azurerm_subnet" "s" {
    count = var.create_subnet ? 1 : 0
    name = "subnet"
}

```

## dynamic blocks
**repeating a nested block, not a resource**

```hcl
# one nsg, n rules - drive by a variable

resource "azurerm_network_security_group" "nsg" {
    name = "nsg-session2"

    dynamic "security_rule" {
        for_each = var.security_rules
        content {
            name = security_rule.key
            priority = security_rule.value.priority
            destination_port_range = security_rule.value.port
    }
}

```

**count/for_each vs dymaic**
count and for_each repeat a whole RESOURCE. dynamic repeats a nested BLOCK inside one resource - like security_rule inside an NSG. Inside it, the iterator is named after the block: security_rule.key and security_rule.value

## Lifecycle rules
**overriding how Terraform creates, replaces and destroyes**
- `create_before_destroy`: when a replace is needed, build the new resource BEFORE removing the old - avoids a downtime gap
- `prevent_destroy`: hard-fail any plan that would destroy this resource - a guard rail for databases, prod state
- `ignore_changes`: ignore drift on specific attributes - for values changed outside Terraform (e.g. by a pipeline or autoscaler)

`lifecycle {prevent_destroy = true}`