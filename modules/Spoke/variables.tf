variable "rg_name" {}
variable "location" {}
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
