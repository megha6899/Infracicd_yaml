############################################
# Get Key Vault
############################################
data "azurerm_key_vault" "kv_server" {
  for_each            = var.server
  name                = var.kv_name
  resource_group_name = var.kv_rg_name
}

############################################
# Read SQL admin username from KV
############################################
data "azurerm_key_vault_secret" "sql_username" {
  for_each     = var.server
  name         = "sqladminuser"
  key_vault_id = data.azurerm_key_vault.kv_server[each.key].id
}

############################################
# Read SQL admin password from KV
############################################
data "azurerm_key_vault_secret" "sql_password" {
  for_each     = var.server
  name         = "sqladminpassword"
  key_vault_id = data.azurerm_key_vault.kv_server[each.key].id
}

############################################
# Create SQL Server
############################################
resource "azurerm_mssql_server" "sql" {
  for_each = var.server

  name                         = each.value.sql_server_name
  resource_group_name          = each.value.rg_name
  location                     = each.value.location
  version                      = each.value.version

  administrator_login          = data.azurerm_key_vault_secret.sql_username[each.key].value
  administrator_login_password = data.azurerm_key_vault_secret.sql_password[each.key].value

  tags = each.value.tags
}
