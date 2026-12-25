module "network" {
  source = "./modules/network"

  resource_group_name = var.resource_group_name
  location            = var.location
  vnet_name           = var.vnet_name
  vnet_address_space  = var.vnet_address_space
  app_subnet_name     = var.app_subnet_name
  app_subnet_prefix   = var.app_subnet_prefix
  data_subnet_name    = var.data_subnet_name
  data_subnet_prefix  = var.data_subnet_prefix
  nsg_name            = var.nsg_name
  tags                = local.common_tags
  nsg_rules           = local.nsg_rules
}