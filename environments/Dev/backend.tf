terraform {
  backend "azurerm" {
    resource_group_name = "az104-rg"
    storage_account_name = "storageterraformm09"
    container_name = "dev-tfstate"
    key = "dev.terraform.tfstate"
  }
}