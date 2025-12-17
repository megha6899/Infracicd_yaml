variable "server" {
  description = "SQL Server configuration"
  type = map(object({
    sql_server_name = string
    rg_name         = string
    location        = string
    version         = string
    tags            = map(string)
  }))
}

variable "kv_name" {
  type        = string
  description = "Key Vault name"
}

variable "kv_rg_name" {
  type        = string
  description = "Key Vault resource group name"
}
