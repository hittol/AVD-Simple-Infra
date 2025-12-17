locals {
  firewall_dnat_rules = {
    "DefaultDnatRuleCollectionGroup" = {
      priority = 100
      collection = {
        name     = "DNAT-APIM"
        priority = 200
        action   = "Dnat"
        rules = [
          {
            name                  = "DNAT_WinAD"
            protocols             = ["TCP"]
            source_addresses      = ["*"]
            destination_address   = module.fw.fw_public_ip_address
            destination_ports     = ["22"]
            translated_address    = module.vm.winad_private_ip_address
            translated_port       = "22"
          }       
        ]
      }
    }
  }
}