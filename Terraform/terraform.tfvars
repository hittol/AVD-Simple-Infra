# ===================================================================
# Resource Group Variables
# ===================================================================

location = "koreacentral"

rg_setting = {
  "HUBRG" = {
    name     = "rg-hub"
    location = "koreacentral"
  },  
  "AVDRG" = {
    name     = "rg-avd"
    location = "koreacentral"
  },  
  "SARG" = {
    name     = "rg-sa"
    location = "koreacentral"
  }
}


# ===================================================================
# VNET Variables
# ===================================================================
//subnet의 nsg 부분 수정
hub_vnet_name               = "hub-vnet"
hub_vnet_address_space      = ["10.0.0.0/23"]
hub_subnets = {
    "AzureFirewallSubnet"             = {
      address_prefixes                = ["10.0.0.0/26"]
    },
    "AzureFirewallManagementSubnet"   = {
      address_prefixes                = ["10.0.0.64/26"]
    }
}

avd_vnet_name                         = "avd-vnet"
avd_vnet_address_space                = ["10.0.2.0/23"]
avd_subnets = {
    "ADSubnet" = {
      address_prefixes                  = ["10.0.2.0/24"]
      nsg_key                           = "addc-nsg"
      default_outbound_access_enabled   = false
    },    
    "SessionSubnet" = {
      address_prefixes                  = ["10.0.3.0/24"]
      nsg_key                           = "session-nsg"
      default_outbound_access_enabled   = false
    }
}

sa_vnet_name                      = "sa-vnet"
sa_vnet_address_space             = ["10.0.3.0/23"]
sa_subnets = {
    "PESubnet" = {
      address_prefixes                  = ["10.0.3.0/27"]
      default_outbound_access_enabled   = false
    }
}


nsg_rule    = {
  "addc-nsg" = {
    rules = [
      {
        name                       = "AllowRDPFromAdmin"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        destination_port_range     = "3389"
        source_address_prefix      = "*"
      }
    ]
  },
  "session-nsg" = {
    rules = [
      {
        name                       = "AllowRDPFromAdmin"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        destination_port_range     = "3389"
        source_address_prefix      = "*"
      }
    ]
  }
}

peer_hub_avd_name = "peer-hub-to-avd"
peer_hub_sa_name  = "peer-hub-to-sa"

# ===================================================================
# VM Variables
# ===================================================================

ip_config_name              = "internal"
ip_address_allocation       = "Static"
winad_private_ip_address    = "10.0.2.5"

winad_vm_name               = "Jump-VM"
winad_VM_Size               = "Standard_B2s"
winad_Disk_Size             = 128
storage_account_type        = "StandardSSD_LRS"
vm_caching                  = "ReadWrite"

admin_username              = "adminuser"

WindowsServer =   {
  publisher   =   "MicrosoftWindowsServer"
  offer       =   "WindowsServer"
  sku         =   "2019-datacenter-gensecond"
  version     =   "latest"
}

# ===================================================================
# AVD Variables
# ===================================================================

avd_name = "Test-AVD"

customrdppolicy = "enablecredsspsupport:i:1;videoplaybackmode:i:1;audiomode:i:0;camerastoredirect:s:;devicestoredirect:s:;drivestoredirect:s:;redirectclipboard:i:0;redirectcomports:i:0;redirectprinters:i:0;redirectsmartcards:i:1;redirectwebauthn:i:1;usbdevicestoredirect:s:;use multimon:i:0;"
hostpool_type = "Personal"
maximum_sessions = 20
hostpool_lb_type = "Persistent"
avdpool_assigntype = "Direct"

//Please set the date to 27 days after the deployment date.
avdpool_expiratedate = "2026-01-10T23:40:52Z"

dag_type = "Desktop"

# ===================================================================
# SA Variables
# ===================================================================

sa_name             = "string"
sa_account_tier     = "Premium"
sa_account_kind     = "FileStorage"
sa_replication_type = "LRS"

share_name          = "files"


# ===================================================================
# FW Variables
# ===================================================================

fw_name               = "Hub-Firewall"
fw_sku                = "Standard"
routetable_name_winad = "rt-winad"
routetable_name_avd   = "rt-avd"