data "azurerm_client_config" "current" {}

# -----------------------------
# 1️⃣ Key Vault Resource
# -----------------------------
resource "azurerm_key_vault" "kv" {
  for_each            = var.key_vault
  name                = each.value.kv_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = "standard"

  enable_rbac_authorization = true

  soft_delete_retention_days = 7
  purge_protection_enabled  = false

  tags = each.value.tags
}

################################
# Key Vault Secrets
################################
resource "azurerm_key_vault_secret" "secrets" {
  for_each = var.secrets

  name         = each.value.name
  value        = each.value.value
  key_vault_id = azurerm_key_vault.kv["kv1"].id
}

################################
# RBAC for Secrets Management
################################
resource "azurerm_role_assignment" "kv_secret_admin" {
  scope                = azurerm_key_vault.kv["kv1"].id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = data.azurerm_client_config.current.object_id
}


