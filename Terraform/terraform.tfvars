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
      default_outbound_access_enabled   = false
    },    
    "SessionSubnet" = {
      address_prefixes                  = ["10.0.3.0/24"]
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

//수정 필요 및 모듈 nsg 부분 수정
nsg_rule    = {
  "hub-nsg" = {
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
//전체 수정 필요
ip_config_name              = "internal"
ip_address_allocation       = "Static"
winad_private_ip_address    = "10.0.0.5"

winad_vm_name               = "Jump-VM"
winad_VM_Size               = "Jump-VM"
winad_Disk_Size             = "Standard_D2s_v5" 
storage_account_type        = "StandardSSD_LRS"
vm_caching                  = "ReadWrite"

admin_username              = "adminuser"

WindowsServer =   {
  publisher   =   "canonical"
  offer       =   "0001-com-ubuntu-server-focal"
  sku         =   "20_04-lts-gen2"
  version     =   "latest"
}

# ===================================================================
# AVD Variables
# ===================================================================

avd_name = ""

customrdppolicy = ""
hostpool_type = ""
maximum_sessions = ""
hostpool_lb_type = ""
avdpool_assigntype = ""
avdpool_expiratedate = ""
dag_type = ""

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