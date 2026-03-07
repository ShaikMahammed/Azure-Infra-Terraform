module "rg" {
  source = "../../modules/Resource-group"
  location = var.location
  rg_name = var.rg_name
}

module "hub_vnet" {
  source = "../../modules/Hub"
  rg_name  = module.rg.rg_name
  location = module.rg.rg_location
  
  # These left-side names MUST match modules/Hub/variables.tf
  hub_vnet_name               = var.hub_vnet_name
  hub_address_space           = var.hub_address_space
  hub_firewall_subnet_name    = var.hub_firewall_subnet_name
  hub_firewall_address_prefix = var.hub_firewall_address_prefix
  hub_appgw_subnet_name       = var.hub_appgw_subnet_name
  hub_appgw_address_prefix    = var.hub_appgw_address_prefix
}

module "spoke_vnet" {
  source = "../../modules/Spoke"
  rg_name  = module.rg.rg_name
  location = module.rg.rg_location

  # Left-side names must match modules/Spoke/variables.tf
  spoke_vnet_name           = var.spoke_vnet_name
  spoke_address_space       = var.spoke_address_space
  spoke_web_subnet_name     = var.spoke_web_subnet_name
  spoke_web_address_prefix   = var.spoke_web_address_prefix
  spoke_app_subnet_name     = var.spoke_app_subnet_name
  spoke_app_address_prefix   = var.spoke_app_address_prefix
}

module "Vnet_peering" {
  source = "../../modules/Vnet-peering"
  rg_name = module.rg.rg_name
  #The right-side names must match with the outputs of the spoke and Hub Vnet Ex:- vnet_name,vnet_id
  #Left-side names must match modules/Vnet_peering/variables.tf
  hub_vnet_name = module.hub_vnet.vnet_name
  hub_vnet_id = module.hub_vnet.vnet_id
  #Spoke 
  spoke_vnet_name = module.spoke_vnet.spoke_vnet_name
  spoke_vnet_id = module.spoke_vnet.spoke_vnet_id
}

module "Vm" {
  source = "../../modules/Vm"
  #The right-side names must match with the outputs of the Resource-Group
  #Left-side names must match modules/Vm/variables.tf
  rg_name = module.rg.rg_name
  location = module.rg.rg_location
  #adding it in spoke-vnet's subnet
  subnet_id = module.spoke_vnet.spoke_web_subnet_id
  vm_name = var.vm_name
  vm_size = var.vm_size
  admin_username = var.admin_username
  admin_password = var.admin_password
}

module "nsg" {
  source = "../../modules/NSG"
  rg_name = module.rg.rg_name
  location = module.rg.rg_location
  hub_bastion_cidr = var.hub_bastion_cidr 
}
resource "azurerm_subnet_network_security_group_association" "web_assoc" {
  subnet_id                 = module.spoke_vnet.spoke_web_subnet_id
  network_security_group_id = module.nsg.nsg_id
}
#----------------------------------------------------

module "appgw" {
  source = "../../modules/Application-Gw"
  rg_name = module.rg.rg_name
  location = module.rg.rg_location
  # Link to the Hub Subnet
  appgw_subnet_id= module.hub_vnet.appgw_id
  appgw_name = var.appgw_name
  app_gw_pip_name = var.app_gw_pip_name
  # Link to the Spoke VM
  web_vm_private_ip = module.Vm.vm_private_ip
}

#------------------------------------------------------

module "firewall" {
  source = "../../modules/Firewall"
  firewall_name = var.firewall_name
  firewall_Public_ip = var.firewall_pip_name
  rg_name = module.rg.rg_name
  location = module.rg.rg_location
  firewall_subnet_id =  module.hub_vnet.firewall_id
  app_gw_private_ip = var.app_gw_private_ip
}


