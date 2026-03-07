terraform {
  required_version = ">= 1.13.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# 1. Resource Group
module "rg" {
  source   = "../../modules/Resource-group"
  location = var.location
  rg_name  = var.rg_name
}

# 2. Hub Vnet
module "hub_vnet" {
  source                      = "../../modules/Hub"
  rg_name                     = module.rg.rg_name
  location                    = module.rg.rg_location
  hub_vnet_name               = var.hub_vnet_name
  hub_address_space           = var.hub_address_space
  hub_firewall_subnet_name    = var.hub_firewall_subnet_name
  hub_firewall_address_prefix = var.hub_firewall_address_prefix
  hub_appgw_subnet_name       = var.hub_appgw_subnet_name
  hub_appgw_address_prefix    = var.hub_appgw_address_prefix
}

# 3. Spoke Vnet
module "spoke_vnet" {
  source                   = "../../modules/Spoke"
  rg_name                  = module.rg.rg_name
  location                 = module.rg.rg_location
  spoke_vnet_name          = var.spoke_vnet_name
  spoke_address_space      = var.spoke_address_space
  spoke_web_subnet_name    = var.spoke_web_subnet_name
  spoke_web_address_prefix = var.spoke_web_address_prefix
  spoke_app_subnet_name    = var.spoke_app_subnet_name
  spoke_app_address_prefix = var.spoke_app_address_prefix
}

# 4. Vnet Peering
module "Vnet_peering" {
  source          = "../../modules/Vnet-peering"
  rg_name         = module.rg.rg_name
  hub_vnet_name   = module.hub_vnet.vnet_name
  hub_vnet_id     = module.hub_vnet.vnet_id
  spoke_vnet_name = module.spoke_vnet.spoke_vnet_name
  spoke_vnet_id   = module.spoke_vnet.spoke_vnet_id
}

# 5. Virtual Machine
module "Vm" {
  source         = "../../modules/Vm"
  rg_name        = module.rg.rg_name
  location       = module.rg.rg_location
  subnet_id      = module.spoke_vnet.spoke_web_subnet_id
  vm_name        = var.vm_name
  vm_size        = var.vm_size
  admin_username = var.admin_username
  admin_password = var.admin_password
}

# 6. NSG & Association
module "nsg" {
  source           = "../../modules/NSG"
  rg_name          = module.rg.rg_name
  location         = module.rg.rg_location
  hub_bastion_cidr = var.hub_bastion_cidr 
}

resource "azurerm_subnet_network_security_group_association" "web_assoc" {
  subnet_id                 = module.spoke_vnet.spoke_web_subnet_id
  network_security_group_id = module.nsg.nsg_id
}

# 7. Application Gateway
module "appgw" {
  source            = "../../modules/Application-Gw"
  rg_name           = module.rg.rg_name
  location          = module.rg.rg_location
  appgw_subnet_id   = module.hub_vnet.appgw_id
  appgw_name        = var.appgw_name
  app_gw_pip_name   = var.app_gw_pip_name
  web_vm_private_ip = module.Vm.vm_private_ip
}

# 8. Firewall
module "firewall" {
  source             = "../../modules/Firewall"
  firewall_name      = var.firewall_name
  firewall_Public_ip = var.firewall_pip_name
  rg_name            = module.rg.rg_name
  location           = module.rg.rg_location
  firewall_subnet_id = module.hub_vnet.firewall_id
  app_gw_private_ip  = var.app_gw_private_ip
}