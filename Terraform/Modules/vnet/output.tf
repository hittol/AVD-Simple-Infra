output "hub_vnet_id" {
  value       = azurerm_virtual_network.hub.id
}

output "hub_subnet_ids" {
  value = {
    for k, v in azurerm_subnet.hub : k => v.id
  }
}

output "hub_subnet_cidrs" {
  value       = { for k, s in azurerm_subnet.hub : k => s.address_prefixes[0] }
}

output "avd_vnet_id" {
  value       = azurerm_virtual_network.avd.id
}

output "avd_subnet_ids" {
  value = {
    for k, v in azurerm_subnet.avd : k => v.id
  }
}

output "avd_subnet_cidrs" {
  value       = { for k, s in azurerm_subnet.avd : k => s.address_prefixes[0] }
}

output "sa_vnet_id" {
  value       = azurerm_virtual_network.sa.id
}

output "sa_subnet_ids" {
  value = {
    for k, v in azurerm_subnet.sa : k => v.id
  }
}

output "sa_subnet_cidrs" {
  value       = { for k, s in azurerm_subnet.sa : k => s.address_prefixes[0] }
}