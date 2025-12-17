variable "rg_name" {
  type = string  
}


variable "location" {
  type = string  
}


# ===================================================================
# VM Settings
# ===================================================================

variable "ip_config_name" {
    type = string
}

variable "ip_address_allocation" {
    type = string
}

variable "winad_vm_name" {
  type        = string
}

variable "winad_private_ip_address" {
  type        = string
}

variable "winad-subnet_id" {
  type = string   
}

variable "winad_VM_Size" {
    type        = string   
}

variable "winad_Disk_Size" {
    type        = string   
}

variable "vm_caching" {
    type = string 
}

variable "storage_account_type" {
    type = string   
}

variable "admin_username" {
    type = string
}

variable "admin_password" {
    type      = string
    sensitive = true
}

variable "WindowsServer" {
    type = object({
        publisher   = string
        offer       = string
        sku         = string
        version     = string
  })
}

