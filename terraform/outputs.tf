output "vnet_id" {
  value = azurerm_virtual_network.main.id
}

output "vnet_name" {
  value = azurerm_virtual_network.main.name
}

output "subnet_id" {
  value = azurerm_subnet.default.id
}

output "vm_name" {
  value = azurerm_windows_virtual_machine.main.name
}

output "vm_public_ip" {
  value       = azurerm_public_ip.vm.ip_address
  description = "RDP target: connect with markadmin@<this-ip>:3389"
}
