terraform {
  backend "azurerm" {
    resource_group_name  = "strg2026"
    storage_account_name = "strg202627"
    container_name       = "my-container202627"
    key                  = "network.tfstate"
  }
}