terraform {
  backend "prod_backend" {
    resource_group_name = "az104-rg"
    storage_account_name = "storageterraformm09"
    container_name = "prod-tfstate"
    key = "prod.terraform.tfstate"
  }
}