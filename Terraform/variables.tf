# ===================================================================
# Resource Group
# ===================================================================

variable "location" {
  type = string
}

variable "rg_setting" {
  type        = map(object({
    location  = optional(string, "koreacentral")
    name      = string
  }))
}
# ===================================================================
# VNET
# ===================================================================


variable "hub_vnet_name" {
  type = string 
}

variable "hub_vnet_address_space" {
  type = list(string)
}

variable "peer_hub_avd_name" {
  type = string
}

variable "peer_hub_sa_name" {
  type = string
}

variable "hub_subnets" {
  type = map(object({
    address_prefixes                = list(string)
    nsg_key                         = optional(string)
    default_outbound_access_enabled = optional(bool)
  }))
}

variable "avd_vnet_name" {
  type = string 
}

variable "avd_vnet_address_space" {
  type = list(string)
}

variable "avd_subnets" {
  type = map(object({
    address_prefixes                = list(string)
    nsg_key                         = optional(string)
    default_outbound_access_enabled = optional(bool)
  }))
}

variable "sa_vnet_name" {
  type = string 
}

variable "sa_vnet_address_space" {
  type = list(string)
}

variable "sa_subnets" {
  type = map(object({
    address_prefixes                = list(string)
    nsg_key                         = optional(string)
    default_outbound_access_enabled = optional(bool)
  }))
}

variable "nsg_rule"  {
  type = map(object({
    rules = list(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = optional(string, "*")
      destination_port_range     = optional(string, "*")
      source_address_prefix      = optional(string, "*")
      destination_address_prefix = optional(string, "*")
    }))
  }))
  default = {}
}

# ===================================================================
# VM
# ===================================================================

variable "ip_config_name" {
  type = string
}

variable "ip_address_allocation" {
  type = string
}

variable "winad_vm_name" {
  type = string
}

variable "winad_private_ip_address" {
  type = string
}

variable "winad_VM_Size" {
  type = string   
}

variable "winad_Disk_Size" {
  type = string   
}

variable "storage_account_type" {
  type = string   
}

variable "vm_caching" {
  type = string 
}

variable "WindowsServer" {
  type = object({
    publisher   = string
    offer       = string
    sku         = string
    version     = string
  })
}

variable "admin_username" {
  type = string
}

variable "admin_password" {
  type      = string
  sensitive = true
}

# ===================================================================
# AVD
# ===================================================================

variable "avd_name" {
  type = string
}

variable "customrdppolicy" {
  type = string
}

variable "hostpool_type" {
  type = string
}

variable "maximum_sessions" {
  type = number
}

variable "hostpool_lb_type" {
  type = string
}

variable "avdpool_assigntype" {
  type = string
}

variable "avdpool_expiratedate" {
  type = string
}

variable "dag_type" {
  type = string
}

# ===================================================================
# SA
# ===================================================================

variable "sa_name" {
  type = string
}

variable "sa_account_tier" {
  type = string
}

variable "sa_account_kind" {
  type = string
}

variable "sa_replication_type" {
  type = string
}

variable "share_name" {
  type = string
}


# ===================================================================
# FW
# ===================================================================

variable "fw_name" {
  type = string
}

variable "fw_sku" {
  type = string
}

variable "routetable_name_winad" {
  type = string
}

variable "routetable_name_avd" {
  type = string
}