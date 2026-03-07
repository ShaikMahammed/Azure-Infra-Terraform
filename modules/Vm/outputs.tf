output "nic_id"{
  value = azurerm_network_interface.vm_nic.id
}

output "vm_id" {
  value = azurerm_linux_virtual_machine.vm01.id
}

output "vm_private_ip" {
  value = azurerm_linux_virtual_machine.vm01.private_ip_address
}