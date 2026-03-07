variable "rg_name" {}
variable "location" {}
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