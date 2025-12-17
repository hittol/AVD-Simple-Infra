variable "rg_name" {
  type = string  
}

variable "location" {
  type = string  
}

variable "hub_fw_subnet_id" {
  type = string
}

variable "hub_manfw_subnet_id" {
  type = string
}

variable "fw_name" {
  type = string
}

variable "fw_sku" {
  type = string
}

variable "routetable_name_winad" {
  type = string
}

variable "winad_subnet_id" {
  type = string
}

variable "routetable_name_avd" {
  type = string
}

variable "avd_subnet_id" {
  type = string
}

# ===================================================================
# Firewall Policy DNAT Rule
# ===================================================================

variable "dnat_rule_collection_groups" {
  type = map(object({
    priority = number
    collection = object({
      name         = string
      priority     = number
      action       = string
      rules = list(object({
        name                  = string
        protocols             = list(string)
        source_addresses      = list(string)
        destination_address   = string
        destination_ports     = list(string)
        translated_address    = string
        translated_port       = string
      }))
    })
  }))
  default = {
  }
}