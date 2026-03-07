# ----------------------------------------------------------------------------------
#Variables of Resource Group
# ------------------------------
rg_name = "Azure-Terraform-Rg"
location = "Korea Central"
# ----------------------------------------------------------------------------------
#Variables of Hub Vnet
# -------------------------------------------------
hub_vnet_name = "Hub-Vnet"
hub_address_space = [ "10.1.0.0/16" ]
hub_firewall_subnet_name = "AzureFirewallSubnet"
hub_firewall_address_prefix = [ "10.1.1.0/24" ]
hub_appgw_subnet_name = "AppGw_Subnet"
hub_appgw_address_prefix = ["10.1.2.0/24"]
# ----------------------------------------------------------------------------------
#Variables of Spoke Vnet
# -------------------------------------------------
spoke_vnet_name = "Spoke-Vnet"
spoke_address_space = [ "10.2.0.0/16" ]
spoke_web_subnet_name = "Web-subnet"
spoke_web_address_prefix = [ "10.2.1.0/24" ]
spoke_app_subnet_name = "App-subnet"
spoke_app_address_prefix = ["10.2.2.0/24"]
# ----------------------------------------------------------------------------------
#Variables of Vm
# -------------------------------------------------
vm_name = "Spoke-Vm01"
vm_size = "Standard_B2ts_v2"
admin_username = "Vm"
admin_password = "Qwer@1234567890"

# ----------------------------------------------------------------------------------
#Variables of NSG
# -------------------------------------------------
hub_bastion_cidr = "10.1.0.0/26"
#"The CIDR block of the AzureBastionSubnet in the Hub VNet from portal"
# ----------------------------------------------------------------------------------
#Variables of App Gw
# -------------------------------------------------
appgw_name = "AppGw"
app_gw_pip_name = "AppGw-PIP"
# ----------------------------------------------------------------------------------
#Variables of Firewall
# -------------------------------------------------------------------------
firewall_name = "Firewall-01"
firewall_pip_name = "Firewall-PIP"
app_gw_private_ip = "10.1.2.10"