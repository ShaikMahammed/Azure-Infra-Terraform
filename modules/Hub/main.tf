resource "azurerm_virtual_network" "vnet" {
  resource_group_name = var.rg_name
  location = var.location
  name = var.hub_vnet_name
  address_space = var.hub_address_space
}

resource "azurerm_subnet" "firewall_subnet" {
  name = var.hub_firewall_subnet_name
  resource_group_name = azurerm_virtual_network.vnet.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes = var.hub_firewall_address_prefix
}

resource "azurerm_subnet" "appgw_subnet" {
  name = var.hub_appgw_subnet_name
  resource_group_name = azurerm_virtual_network.vnet.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes = var.hub_appgw_address_prefix
}