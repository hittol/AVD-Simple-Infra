# ===================================================================
# Private DNS Zone Create
# ===================================================================

resource "azurerm_private_dns_zone" "sa-file-dns" {
  name                  = "privatelink.file.core.windows.net"
  resource_group_name   = var.rg_name
}

resource "azurerm_private_dns_zone_virtual_network_link" "sa-file-link" {
  name                  = "link-avd"
  resource_group_name   = var.rg_name
  private_dns_zone_name = azurerm_private_dns_zone.sa-file-dns.name
  virtual_network_id    = var.sa_vnet_id
}

# ===================================================================
# Create StorageAccount
# ===================================================================

resource "azurerm_storage_account" "sa" {
  name                      = var.sa_name
  resource_group_name       = var.rg_name
  location                  = var.location
  account_tier              = var.sa_account_tier
  account_replication_type  = var.sa_replication_type
  account_kind              = var.sa_account_kind
}

resource "azurerm_storage_share" "FSShare" {
  name                      = var.share_name
  storage_account_id        = azurerm_storage_account.sa.id
  quota                     = 50
  depends_on                = [azurerm_storage_account.sa]
}

# ===================================================================
# Private Link Create
# ===================================================================

resource "azurerm_private_endpoint" "sa-pe" {
  name                = "pe-${var.sa_name}"
  location            = var.location
  resource_group_name = var.rg_name
  subnet_id           = var.sa_subnet_id

  private_service_connection {
    name                           = "pe-conn-${var.sa_name}"
    is_manual_connection           = false
    private_connection_resource_id = azurerm_storage_account.sa.id
    subresource_names              = ["file"]
  }

  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = [azurerm_private_dns_zone.sa-file-dns.id]
  }
}

# ===================================================================