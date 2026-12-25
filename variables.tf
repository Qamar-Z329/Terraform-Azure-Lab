variable "resource_group_name" {
  type    = string
  default = "rg2026"
}

variable "virtual_network_name" {
  type    = string
  default = "vnet2026"
}

variable "location" {
  type    = string
  default = "germanywestcentral"
}

variable "vnet_address_space" {
  type    = list(string)
  default = ["10.20.0.0/16"]
}

variable "app_subnet_name" {
  type    = string
  default = "snetapp"
}

variable "app_subnet_prefix" {
  type    = list(string)
  default = ["10.20.1.0/24"]
}

variable "data_subnet_name" {
  type    = string
  default = "snetdata"
}

variable "data_subnet_prefix" {
  type    = list(string)
  default = ["10.20.2.0/24"]
}
variable "vnet_name" {
  type = string
}

variable "nsg_name" {
  type = string
}