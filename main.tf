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

module "aks" {
  source = "./modules/aks"

  cluster_name        = "aks-lab-2026"
  location            = var.location
  resource_group_name = module.network.resource_group_name
  dns_prefix          = "akslab2026"
  app_subnet_id       = module.network.app_subnet_id
  node_count          = 1
  node_vm_size        = "Standard_DS2_v2"
  tags                = local.common_tags
}