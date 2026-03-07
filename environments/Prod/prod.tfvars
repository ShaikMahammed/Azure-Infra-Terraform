# ----------------------------------------------------------------------------------
# Variables of Resource Group
# ----------------------------------------------------------------------------------
rg_name  = "Prod-Azure-Infra-Rg"
location = "Korea Central"

# ----------------------------------------------------------------------------------
# Variables of Hub Vnet (Production Space)
# ----------------------------------------------------------------------------------
hub_vnet_name               = "Prod-Hub-Vnet"
hub_address_space           = ["10.10.0.0/16"]
hub_firewall_subnet_name    = "AzureFirewallSubnet" # Must stay this name for Azure
hub_firewall_address_prefix = ["10.10.1.0/24"]
hub_appgw_subnet_name       = "Prod-AppGw-Subnet"
hub_appgw_address_prefix    = ["10.10.2.0/24"]

# ----------------------------------------------------------------------------------
# Variables of Spoke Vnet (Production Space)
# ----------------------------------------------------------------------------------
spoke_vnet_name            = "Prod-Spoke-Vnet"
spoke_address_space        = ["10.20.0.0/16"]
spoke_web_subnet_name      = "Prod-Web-Subnet"
spoke_web_address_prefix   = ["10.20.1.0/24"]
spoke_app_subnet_name      = "Prod-App-Subnet"
spoke_app_address_prefix   = ["10.20.2.0/24"]

# ----------------------------------------------------------------------------------
# Variables of Vm
# ----------------------------------------------------------------------------------
vm_name        = "Prod-Spoke-Vm01"
vm_size        = "Standard_D2s_v5" # Standard size for Prod
admin_username = "ProdAdmin"
admin_password = "ProdSecure@12345678" # Ensure you rotate this

# ----------------------------------------------------------------------------------
# Variables of NSG
# ----------------------------------------------------------------------------------
hub_bastion_cidr = "10.10.0.0/26"

# ----------------------------------------------------------------------------------
# Variables of App Gateway
# ----------------------------------------------------------------------------------
appgw_name      = "Prod-AppGw"
app_gw_pip_name = "Prod-AppGw-PIP"

# ----------------------------------------------------------------------------------
# Variables of Firewall
# ----------------------------------------------------------------------------------
firewall_name     = "Prod-Firewall-01"
firewall_pip_name = "Prod-Firewall-PIP"
app_gw_private_ip = "10.10.2.10" # Matche with  the Prod Hub AppGW Subnet range