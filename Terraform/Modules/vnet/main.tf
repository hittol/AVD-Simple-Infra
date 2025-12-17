# ===================================================================
# Create VNet
# ===================================================================
resource "azurerm_virtual_network" "hub" {
  name                = var.hub_vnet_name
  address_space       = var.hub_vnet_address_space
  location            = var.location
  resource_group_name = var.Hub_rg_name
}

resource "azurerm_virtual_network" "avd" {
  name                = var.avd_vnet_name
  address_space       = var.avd_vnet_address_space
  location            = var.location
  resource_group_name = var.avd_rg_name
}

resource "azurerm_virtual_network" "sa" {
  name                = var.sa_vnet_name
  address_space       = var.sa_vnet_address_space
  location            = var.location
  resource_group_name = var.sa_rg_name
}

# ===================================================================
# Create Subnet
# ===================================================================

resource "azurerm_subnet" "hub" {
  for_each                        = var.hub_subnets
  name                            = each.key
  resource_group_name             = var.Hub_rg_name
  virtual_network_name            = azurerm_virtual_network.hub.name
  address_prefixes                = each.value.address_prefixes
  default_outbound_access_enabled = each.value.default_outbound_access_enabled
}

resource "azurerm_subnet" "avd" {
  for_each                        = var.avd_subnets
  name                            = each.key
  resource_group_name             = var.avd_rg_name
  virtual_network_name            = azurerm_virtual_network.avd.name
  address_prefixes                = each.value.address_prefixes
  default_outbound_access_enabled = each.value.default_outbound_access_enabled
}

resource "azurerm_subnet" "sa" {
  for_each                        = var.sa_subnets
  name                            = each.key
  resource_group_name             = var.sa_rg_name
  virtual_network_name            = azurerm_virtual_network.sa.name
  address_prefixes                = each.value.address_prefixes
  default_outbound_access_enabled = each.value.default_outbound_access_enabled
}

# ===================================================================
# Create NSG
# ===================================================================

resource "azurerm_network_security_group" "nsg" {
  for_each            = var.network_security_groups_rule
  name                = each.key
  location            = var.location
  resource_group_name = var.Hub_rg_name

  dynamic "security_rule" {
    for_each = each.value.rules
    content {
      name                       = security_rule.value.name
      priority                   = security_rule.value.priority
      direction                  = security_rule.value.direction
      access                     = security_rule.value.access
      protocol                   = security_rule.value.protocol
      source_port_range          = security_rule.value.source_port_range
      destination_port_range     = security_rule.value.destination_port_range
      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = security_rule.value.destination_address_prefix
    }
  }
}

# ===================================================================
# Connect NSG to Subnet
# ===================================================================

resource "azurerm_subnet_network_security_group_association" "hub_nsg_assoc" {
  for_each = { for k, v in var.hub_subnets : k => v if v.nsg_key != null }
  subnet_id                 = azurerm_subnet.hub[each.key].id
  network_security_group_id = azurerm_network_security_group.nsg[each.value.nsg_key].id
}

resource "azurerm_subnet_network_security_group_association" "avd_nsg_assoc" {
  for_each = { for k, v in var.avd_subnets : k => v if v.nsg_key != null }
  subnet_id                 = azurerm_subnet.avd[each.key].id
  network_security_group_id = azurerm_network_security_group.nsg[each.value.nsg_key].id
}

# ===================================================================
# VNET Peering
# ===================================================================

resource "azurerm_virtual_network_peering" "hub_to_avd" {
  name                         = var.peer_hub_avd_name
  resource_group_name          = var.Hub_rg_name
  virtual_network_name         = azurerm_virtual_network.hub.name
  remote_virtual_network_id    = azurerm_virtual_network.avd.id

  allow_forwarded_traffic      = true
  allow_virtual_network_access = true
  allow_gateway_transit        = true  
  depends_on                   = [azurerm_subnet_network_security_group_association.avd_nsg_assoc]
}

resource "azurerm_virtual_network_peering" "avd_to_hub" {
  name                         = var.peer_hub_avd_name
  resource_group_name          = var.Hub_rg_name
  virtual_network_name         = azurerm_virtual_network.avd.name
  remote_virtual_network_id    = azurerm_virtual_network.hub.id

  allow_forwarded_traffic      = true
  allow_virtual_network_access = true
  use_remote_gateways          = true
  depends_on                   = [azurerm_subnet_network_security_group_association.avd_nsg_assoc]
}

resource "azurerm_virtual_network_peering" "hub_to_sa" {
  name                         = var.peer_hub_sa_name
  resource_group_name          = var.Hub_rg_name
  virtual_network_name         = azurerm_virtual_network.hub.name
  remote_virtual_network_id    = azurerm_virtual_network.sa.id

  allow_forwarded_traffic      = true
  allow_virtual_network_access = true
  allow_gateway_transit        = true  
  depends_on                   = [azurerm_subnet_network_security_group_association.avd_nsg_assoc]
}

resource "azurerm_virtual_network_peering" "sa_to_hub" {
  name                         = var.peer_hub_sa_name
  resource_group_name          = var.Hub_rg_name
  virtual_network_name         = azurerm_virtual_network.sa.name
  remote_virtual_network_id    = azurerm_virtual_network.hub.id

  allow_forwarded_traffic      = true
  allow_virtual_network_access = true
  use_remote_gateways          = true
  depends_on                   = [azurerm_subnet_network_security_group_association.avd_nsg_assoc]
}