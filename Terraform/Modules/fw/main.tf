# ===================================================================
# Create NIC
# ===================================================================

resource "azurerm_public_ip" "fw-pip" {
  name                = "${var.fw_name}-pip"
  resource_group_name = var.rg_name
  location            = var.location
  allocation_method   = "Static"
  sku                 = var.fw_sku
}

resource "azurerm_public_ip" "managed-fw-pip" {
  name                = "${var.fw_name}-managed-pip"
  resource_group_name = var.rg_name
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"
}

# ===================================================================

# ===================================================================
# Create Firewall&Policy
# ===================================================================

resource "azurerm_firewall_policy" "fw_policy" {
  name                = "${var.fw_name}-policy"
  resource_group_name = var.rg_name
  location            = var.location
}

resource "azurerm_firewall" "fw" {
  name                = var.fw_name
  resource_group_name = var.rg_name
  location            = var.location
  sku_name            = "AZFW_VNet"
  sku_tier            = var.fw_sku

  ip_configuration {
    name                 = "configuration"
    subnet_id            = var.hub_fw_subnet_id
    public_ip_address_id = azurerm_public_ip.fw-pip.id
  }

  management_ip_configuration {
    name                 = "managedConfiguration"
    subnet_id            = var.hub_manfw_subnet_id
    public_ip_address_id = azurerm_public_ip.managed-fw-pip.id
  }
  
  firewall_policy_id = azurerm_firewall_policy.fw_policy.id

}

# ===================================================================
# Create Firewall Policy Rule
# ===================================================================


resource "azurerm_firewall_policy_rule_collection_group" "dnat_rule" {
  for_each            = var.dnat_rule_collection_groups
  name                = each.key
  firewall_policy_id  = azurerm_firewall_policy.fw_policy.id
  priority            = each.value.priority

  nat_rule_collection {
    name      = each.value.collection.name
    priority  = each.value.collection.priority
    action    = each.value.collection.action

    dynamic "rule" {
      for_each = each.value.collection.rules
      content {
        name                = rule.value.name
        protocols           = rule.value.protocols
        source_addresses    = rule.value.source_addresses
        destination_address = rule.value.destination_address
        destination_ports   = rule.value.destination_ports
        translated_address  = rule.value.translated_address
        translated_port     = rule.value.translated_port
      }
    }
  }
}

# ===================================================================


# ===================================================================
# Create UDR
# ===================================================================

resource "azurerm_route_table" "rt_winad" {
  name                = var.routetable_name_winad
  resource_group_name = var.rg_name
  location            = var.location

  route {
    name                   = "To-Internet"
    address_prefix         = "0.0.0.0/0"
    next_hop_type          = "VirtualAppliance"
    next_hop_in_ip_address = azurerm_firewall.fw.ip_configuration[0].private_ip_address
  }
}

resource "azurerm_subnet_route_table_association" "rt_jump_asso" {
  subnet_id      = var.winad_subnet_id
  route_table_id = azurerm_route_table.rt_winad.id

}

resource "azurerm_route_table" "rt_avd" {
  name                = var.routetable_name_avd
  resource_group_name = var.rg_name
  location            = var.location

  route {
    name                   = "To-App"
    address_prefix         = "0.0.0.0/0"
    next_hop_type          = "VirtualAppliance"
    next_hop_in_ip_address = azurerm_firewall.fw.ip_configuration[0].private_ip_address
  }
}

resource "azurerm_subnet_route_table_association" "rt_aks_asso" {
  subnet_id      = var.avd_subnet_id
  route_table_id = azurerm_route_table.rt_avd.id
}