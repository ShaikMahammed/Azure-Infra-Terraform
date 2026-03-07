resource "azurerm_network_security_group" "vm_nsg" {
  name = "allow-ssh"
  resource_group_name = var.rg_name
  location = var.location
  security_rule {
    name = "allow-ssh"
    access = "Allow"
    priority = 123
    protocol = "Tcp"
    direction = "Inbound"
    source_port_range = "*"
    # Replace this with your actual Hub Bastion Subnet CIDR From portal
    source_address_prefix = var.hub_bastion_cidr
    destination_port_range = "22"
    destination_address_prefix = "*"
  }
}
