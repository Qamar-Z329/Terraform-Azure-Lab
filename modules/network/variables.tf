variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vnet_name" {
  type = string
}

variable "vnet_address_space" {
  type = list(string)
}

variable "app_subnet_name" {
  type = string
}

variable "app_subnet_prefix" {
  type = list(string)
}

variable "data_subnet_name" {
  type = string
}

variable "data_subnet_prefix" {
  type = list(string)
}

variable "nsg_name" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "nsg_rules" {
  type = map(object({
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
}