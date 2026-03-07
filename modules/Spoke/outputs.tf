output "spoke_vnet_id" {
  value =  azurerm_virtual_network.spoke_vnet.id
}

output "spoke_vnet_name" {
  value = azurerm_virtual_network.spoke_vnet.name
}

output "spoke_web_subnet_id" {
  value = azurerm_subnet.web_subnet.id
  
}
output "spoke_app_subnet_id" {
  value = azurerm_subnet.app_subnet.id
  
}