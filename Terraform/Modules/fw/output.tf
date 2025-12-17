output "firewall_name" {
  value = azurerm_firewall.fw.name
}

output "firewall_id" {
  value = azurerm_firewall.fw.id
}

output "fw_public_ip_address" {
  value       = azurerm_public_ip.fw-pip.ip_address
}