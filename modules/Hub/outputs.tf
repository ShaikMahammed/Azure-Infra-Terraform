output "vnet_name" {
  value = azurerm_virtual_network.vnet.name
}

output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}

output "firewall_id" {
  value = azurerm_subnet.firewall_subnet.id
}

output "appgw_id" {
  value = azurerm_subnet.appgw_subnet.id
}