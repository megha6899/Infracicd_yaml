variable "vm" {
  description = "Map of VM configurations"
  type = map(object({
    vm_name     = string
    rg_name     = string
    location    = string
    size        = string
    nic_name    = string
    pip_name    = string
    subnet_name = string
    vnet_name   = string

    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })

    custom_data = optional(string)
  tags        = optional(map(string)) 
  }))
}

variable "kv_name" {
  type        = string
  description = "Key Vault name for fetching secrets"
}

variable "kv_rg_name" {
  type        = string
  description = "Resource Group name of Key Vault"
}
