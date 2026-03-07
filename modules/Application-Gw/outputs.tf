output "appgw_id" {
  description = "The ID of the Application Gateway"
  value       = azurerm_application_gateway.appgw.id 
}

output "appgw_public_ip" {
  description = "The Public IP address of the Application Gateway"
  value       = azurerm_public_ip.appgw_pip.ip_address
}

output "appgw_backend_address_pool_id" {
  description = "The ID of the Backend Address Pool"
  # Using element() or [0] to get the first pool from the set
  value       = tolist(azurerm_application_gateway.appgw.backend_address_pool)[0].id
}

output "appgw_private_ip" {
  description = "The Private IP of the Application Gateway"
  # Pulls the internal IP assigned from your Hub Subnet
  value       = azurerm_application_gateway.appgw.frontend_ip_configuration[0].private_ip_address
}