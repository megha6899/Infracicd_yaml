variable "rg" {
  type = map(object({
    name       = string
    location   = string
    managed_by = string
    tags       = map(string)
  }))
}

variable "vnet" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    tags                = optional(map(string))
    subnets = optional(list(object({
      name             = string
      address_prefixes = list(string)
    })), [])
  }))
}
variable "public_ip" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    allocation_method   = string
    tags                = optional(map(string), {})
  }))
}

// variable "bastion" {
//   type = map(object({
//     bastion_name = string
//     location     = string
//     rg_name      = string
//     vnet_name    = string
//     subnet_name  = string
//     pip_name     = string

//     ip_configuration = object({
//       name = string
//     })
//   }))
// }

variable "nsg" {
  description = "NSG with optional security rules"
  type = map(object({
    nsg_name     = string
    location = string
    rg_name  = string
    security_rules = optional(map(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    })))
  }))
}


variable "nic_nsg_ids" {
  description = "A map of objects containing NIC and NSG names along with their resource group names."
  type = map(object({
    nic_name = string
    nsg_name = string
    rg_name  = string
  }))
}

variable "vm" {
  type = map(object(
    {
      nic_name               = string
      location               = string
      rg_name                = string
      vnet_name              = string
      subnet_name            = string
      pip_name               = string
      vm_name                = string
      size                   = string
     
      source_image_reference = map(string)
      custom_data            = optional(string)
    }
  ))
}
variable "key_vault" {
  type = map(object({
    kv_name  = string
    location = string
    rg_name  = string
    # Optional fields if you want to customize
    enabled_for_disk_encryption = optional(bool, true)
    soft_delete_retention_days  = optional(number, 7)
    purge_protection_enabled    = optional(bool, false)
    sku_name                    = optional(string, "standard")
    tags                        = optional(map(string))
  }))
}

variable "secrets" {
  description = "Map of secrets where each secret has a name and value"
  type = map(object({
    name  = string
    value = string
  }))
  # sensitive = true
}

variable "server" {
  type = map(object({
    sql_server_name = string
    rg_name         = string
    location        = string
    version         = string
   
    tags            = map(string)
  }))
}


variable "db" {
  type = map(object({
    sql_db_name  = string
    server_ids   = string
    collation    = string
    license_type = string
    max_size_gb  = string
    sku_name     = string
    enclave_type = string
    tags         = optional(map(string))
  }))
}

variable "lb" {
  type = map(object({
    pip_name = string
    rg_name  = string
    lb_name  = string
    location = string
    sku      = string
    frontend_ip_config = list(object({ # Ensure name same as used in main.tf
      name = string
    }))
  }))
}
variable "backend_pool" {
  type = map(object({
    rg_name           = string
    lb_name           = string
    backend_pool_name = string
  }))
}
variable "nic_bp_association" {
  type = map(object({
    nic_name                  = string
    nic_rg_name               = string
    lb_name                   = string
    rg_name                   = string
    backend_address_pool_name = string
    nic_ip_config_name     = string
  }))
}

variable "lb_probe" {
  type = map(object({
    probe_name     = string
    probe_protocol = string
    probe_port     = number
    rg_name        = string
    lb_name        = string
  }))
}

variable "lb_rule" {
  type = map(object({
    lb_name                         = string
    rg_name                         = string
    backend_address_pool_name = string
    lb_rule_name                    = string
    protocol                        = string
    frontend_port                   = number
    backend_port                    = number
    frontend_ip_configuration_name  = string
    probe_name                      = string
  }))
}


# variable "lb_probe_ids" {
#   type = map(string)
# }

variable "nics" {
  description = "Map of NIC configurations"
  type = map(object({
    nic_name    = string
    rg_name     = string
    vnet_name   = string
    subnet_name = string
    location    = string

    ip_configurations = optional(map(object({
      ip_config_name        = string
      private_ip_allocation = string
      private_ip_address    = optional(string)
      public_ip_name        = optional(string)
      primary               = optional(bool, false)
    })))
  }))
}


