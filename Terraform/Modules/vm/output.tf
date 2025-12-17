output "winad_vm_id" {
  value       = azurerm_windows_virtual_machine.WinAD_VM.id
}

output "winad_private_ip_address" {
  value       = azurerm_network_interface.nic_WinAD.private_ip_address
}

output "winad_nic_name" {
  value       = azurerm_network_interface.nic_WinAD.ip_configuration[0].name
}

output "winad_nic_id" {
  value       = azurerm_network_interface.nic_WinAD.id
}