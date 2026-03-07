# ----------------------------------------------------------------------------------
#Variables of Resource Group
# ----------------------------------------------------------------------------------
variable "rg_name" {}
variable "location" {}
# ----------------------------------------------------------------------------------
#Variables of Hub Vnet
# -------------------------------------------------
variable "hub_vnet_name" {}
variable "hub_firewall_subnet_name" {}
variable "hub_address_space" {
  type = list(string)
}
variable "hub_firewall_address_prefix" {
  type = list(string)
}
variable "hub_appgw_subnet_name"{}
variable "hub_appgw_address_prefix" {}
# ----------------------------------------------------------------------------------
#Variables of Spoke Vnet
# -------------------------------------------------
variable "spoke_vnet_name" {}
variable "spoke_web_subnet_name" {}
variable "spoke_address_space" {
  type = list(string)
}
variable "spoke_web_address_prefix" {
  type = list(string)
}
variable "spoke_app_subnet_name" {}
variable "spoke_app_address_prefix" {}

# ----------------------------------------------------------------------------------
#Variables of Vm
# -------------------------------------------------
variable "vm_name" {}
variable "vm_size" {}
variable "admin_username" {}
variable "admin_password" {}

# ----------------------------------------------------------------------------------
#Variables of NSG
# -------------------------------------------------
variable "hub_bastion_cidr" {
  description = "The CIDR block of the AzureBastionSubnet in the Hub VNet "
}
# ----------------------------------------------------------------------------------
#Variables of App Gateway already declared in above Hub Vnet
# -------------------------------------------------------------------------
variable "appgw_name" {}
variable "app_gw_pip_name" {}
# ----------------------------------------------------------------------------------
#Variables of Firewall_Subnet already declared in above Hub Vnet
# -------------------------------------------------------------------------
variable "firewall_name" {
  description = "Name of the Azure Firewall"
}

variable "firewall_pip_name" {
  description = "Name of the Firewall Public IP"
}
variable "app_gw_private_ip" {
  default = "10.1.2.10"
}





