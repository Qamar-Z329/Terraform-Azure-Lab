output "resource_group_name" {
  value = module.network.resource_group_name
}

output "vnet_id" {
  value = module.network.vnet_id
}

output "app_subnet_id" {
  value = module.network.app_subnet_id
}

output "data_subnet_id" {
  value = module.network.data_subnet_id
}

output "app_nsg_id" {
  value = module.network.app_nsg_id
}