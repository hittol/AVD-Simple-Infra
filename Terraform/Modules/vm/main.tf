# ===================================================================
# Create NIC
# ===================================================================

resource "azurerm_network_interface" "nic_WinAD"{
    name                            = "${var.winad_vm_name}-nic"
    location                        = var.location
    resource_group_name             = var.rg_name
    accelerated_networking_enabled  = true

    ip_configuration {
        name                            = var.ip_config_name
        subnet_id                       = var.winad-subnet_id
        private_ip_address_allocation   = var.ip_address_allocation
        private_ip_address              = var.winad_private_ip_address
    }
}

# ===================================================================


# ===================================================================
# Create VM
# ===================================================================

resource "azurerm_windows_virtual_machine" "WinAD_VM" {
    name                    = var.winad_vm_name
    location                = var.location
    resource_group_name     = var.rg_name
    network_interface_ids   = [azurerm_network_interface.nic_WinAD.id]
    size                    = var.winad_VM_Size

    admin_username          = var.admin_username
    admin_password          = var.admin_password 

    os_disk {
        name                    = "${var.winad_vm_name}_osdisk"
        caching                 = var.vm_caching
        storage_account_type    = var.storage_account_type
        disk_size_gb            = var.winad_Disk_Size 
    }

    source_image_reference {
        publisher = var.WindowsServer.publisher
        offer     = var.WindowsServer.offer
        sku       = var.WindowsServer.sku
        version   = var.WindowsServer.version
    }
}

# ===================================================================
# VM Extenstion
# ===================================================================