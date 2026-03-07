# --- Resource Group ---
variable "rg_name" {}
variable "location" {}

# --- Hub Vnet ---
variable "hub_vnet_name" {}
variable "hub_address_space" { type = list(string) }
variable "hub_firewall_subnet_name" {}
variable "hub_firewall_address_prefix" { type = list(string) }
variable "hub_appgw_subnet_name" {}
variable "hub_appgw_address_prefix" { type = list(string) }

# --- Spoke Vnet ---
variable "spoke_vnet_name" {}
variable "spoke_address_space" { type = list(string) }
variable "spoke_web_subnet_name" {}
variable "spoke_web_address_prefix" { type = list(string) }
variable "spoke_app_subnet_name" {}
variable "spoke_app_address_prefix" { type = list(string) }

# --- Virtual Machine ---
variable "vm_name" {}
variable "vm_size" {}
variable "admin_username" {}
variable "admin_password" {}

# --- Networking & Security ---
variable "hub_bastion_cidr" {}
variable "appgw_name" {}
variable "app_gw_pip_name" {}
variable "firewall_name" {}
variable "firewall_pip_name" {}
variable "app_gw_private_ip" {}