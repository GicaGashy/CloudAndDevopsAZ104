variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vnet_address_space" {
  type = list(string)
}

variable "subnet_prefix" {
  type = string
}

variable "security_rules" {
  type = map(object({ priority = number, port = string }))
}
