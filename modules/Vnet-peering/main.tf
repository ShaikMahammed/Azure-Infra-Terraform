#Allow_gateway_transit and use_remote_gateways are critical 
#if you plan to use a VPN Gateway or ExpressRoute in the Hub to provide connectivity to the Spokes.

resource "azurerm_virtual_network_peering" "hub_to_spoke" {
  name = "Hub-to-Spoke"
  resource_group_name = var.rg_name
  virtual_network_name = var.hub_vnet_name
  remote_virtual_network_id = var.spoke_vnet_id
  allow_forwarded_traffic = true
  allow_virtual_network_access = true
}

resource "azurerm_virtual_network_peering" "spoke_to_hub" {
  name = "Spoke-to-Hub"
  virtual_network_name = var.spoke_vnet_name
  resource_group_name = var.rg_name
  remote_virtual_network_id = var.hub_vnet_id
  allow_forwarded_traffic = true
  allow_virtual_network_access = true
}