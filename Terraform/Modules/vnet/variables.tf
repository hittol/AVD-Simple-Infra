variable "location" {
  type = string  
}

variable "Hub_rg_name" {
  type = string  
}

variable "avd_rg_name" {
  type = string  
}

variable "sa_rg_name" {
  type = string  
}

variable "peer_hub_avd_name" {
  type = string
}

variable "peer_hub_sa_name" {
  type = string
}


# ===================================================================
# VNet
# ===================================================================

variable "hub_vnet_name" {
  type        = string 
}

variable "hub_vnet_address_space" {
  type        = list(string)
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

# ===================================================================
# NSG
# ===================================================================

variable "network_security_groups_rule" {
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