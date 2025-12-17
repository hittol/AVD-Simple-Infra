# ===================================================================
# module area
# ===================================================================

module "rg" {
    source      = "./Modules/rg"
    rg_setting  = var.rg_setting
}

module "vnet" {
    source                          = "./Modules/vnet"
    location                        = var.location
    Hub_rg_name                     = module.rg.rg["HUBRG"].name
    hub_vnet_name                   = var.hub_vnet_name
    hub_vnet_address_space          = var.hub_vnet_address_space
    hub_subnets                     = var.hub_subnets
    avd_rg_name                     = module.rg.rg["AVDRG"].name
    avd_vnet_name                   = var.avd_vnet_name
    avd_vnet_address_space          = var.avd_vnet_address_space
    avd_subnets                     = var.avd_subnets
    sa_rg_name                      = module.rg.rg["SARG"].name
    sa_vnet_name                    = var.sa_vnet_name
    sa_vnet_address_space           = var.sa_vnet_address_space
    sa_subnets                      = var.sa_subnets
    network_security_groups_rule    = var.nsg_rule
    peer_hub_avd_name               = var.peer_hub_avd_name
    peer_hub_sa_name                = var.peer_hub_sa_name
    depends_on                      = [module.rg]
}

module "vm" {
    source                          = "./Modules/vm"
    rg_name                         = module.rg.rg["AVDRG"].name
    location                        = var.location
    winad_vm_name                   = var.winad_vm_name
    winad_private_ip_address        = var.winad_private_ip_address
    winad-subnet_id                 = module.vnet.avd_subnet_ids["ADSubnet"]
    storage_account_type            = var.storage_account_type
    ip_config_name                  = var.ip_config_name
    ip_address_allocation           = var.ip_address_allocation
    winad_VM_Size                   = var.winad_VM_Size
    winad_Disk_Size                 = var.winad_Disk_Size 
    vm_caching                      = var.vm_caching
    admin_username                  = var.admin_username
    admin_password                  = var.admin_password
    WindowsServer                   = var.WindowsServer
    depends_on                      = [module.vnet]
}

module "avd" {
    source                          = "./Modules/avd"
    rg_name                         = module.rg.rg["AVDRG"].name
    location                        = var.location
    avd_name                        = var.avd_name
    customrdppolicy                 = var.customrdppolicy
    hostpool_type                   = var.hostpool_type
    maximum_sessions                = var.maximum_sessions
    hostpool_lb_type                = var.hostpool_lb_type
    avdpool_assigntype              = var.avdpool_assigntype
    avdpool_expiratedate            = var.avdpool_expiratedate
    dag_type                        = var.dag_type
    depends_on                      = [module.vm]
}

module "sa" {
    source                          = "./Modules/sa"
    rg_name                         = module.rg.rg["SARG"].name
    location                        = var.location
    sa_vnet_id                      = module.vnet.sa_vnet_id
    sa_name                         = var.sa_name
    sa_account_tier                 = var.sa_account_tier 
    sa_account_kind                 = var.sa_account_kind
    sa_subnet_id                    = module.vnet.sa_subnet_ids["PESubnet"]
    sa_replication_type             = var.sa_replication_type
    share_name                      = var.share_name
    depends_on                      = [module.vm]
}

module "fw" {
    source                          = "./Modules/fw"
    rg_name                         = module.rg.rg["HUBRG"].name
    location                        = var.location
    hub_fw_subnet_id                = module.vnet.hub_subnet_ids["AzureFirewallSubnet"]
    hub_manfw_subnet_id             = module.vnet.hub_subnet_ids["AzureFirewallManagementSubnet"]
    fw_name                         = var.fw_name
    fw_sku                          = var.fw_sku
    dnat_rule_collection_groups     = local.firewall_dnat_rules
    routetable_name_winad           = var.routetable_name_winad
    winad_subnet_id                 = module.vnet.avd_subnet_ids["ADSubnet"]
    routetable_name_avd             = var.routetable_name_avd
    avd_subnet_id                   = module.vnet.avd_subnet_ids["ADSubnet"]
    depends_on                      = [module.avd]
}


