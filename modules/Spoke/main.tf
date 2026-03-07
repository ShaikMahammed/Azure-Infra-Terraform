resource "azurerm_virtual_network" "spoke_vnet" {
  name = var.spoke_vnet_name
  resource_group_name = var.rg_name
  location = var.location
  address_space = var.spoke_address_space
}

resource "azurerm_subnet" "web_subnet" {
  name = var.spoke_web_subnet_name
  resource_group_name = azurerm_virtual_network.spoke_vnet.resource_group_name
  virtual_network_name = azurerm_virtual_network.spoke_vnet.name
  address_prefixes = var.spoke_web_address_prefix
}

resource "azurerm_subnet" "app_subnet" {
  name = var.spoke_app_subnet_name
  resource_group_name = azurerm_virtual_network.spoke_vnet.resource_group_name
  virtual_network_name = azurerm_virtual_network.spoke_vnet.name
  address_prefixes = var.spoke_app_address_prefix
}